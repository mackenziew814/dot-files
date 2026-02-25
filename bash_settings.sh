function append_path {
  case ":$PATH" in
    *":$1"*) ;;
    *) PATH="$1:$PATH" ;;
}

append_path


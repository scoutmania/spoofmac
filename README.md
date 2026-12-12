# spoofmac

a simple bash script for spoofing & resetting Wi-Fi MAC addresses with NetworkManager on Linux systems. it prevents NetworkManager from resetting your Wi-Fi card back to its permanent MAC address.

# requirements 

* `NetworkManager` (`nmcli`)
* `macchanger`
* `iproute2` (`ip`)

# how to install

copy the `spoofmac` and `resetmac` functions, and put them in the bottom of your ~/.bashrc.
then, reload your shell config:
```bash
   source ~/.bashrc
   ```

# usage 
to spoof your MAC address, run

```bash
  spoofmac
  ```

then run macchanger -s {interface name}. if your current MAC and permanent MAC are different, then it worked.


to reset your MAC to your permanent one, run

```bash
  resetmac
  ```

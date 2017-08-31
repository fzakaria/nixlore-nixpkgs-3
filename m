From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluez: 5.43 -> 5.45
Date: Thu, 31 Aug 2017 09:37:56 +0000
Message-ID: <26019.c326244224@nixpkgs.nixlore.dev>
In-Reply-To: <26019@nixpkgs.nixlore.dev>
References: <26019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26019#issuecomment-326244224
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are links in bin that point to wrong paths (../test):

```
total 941
-r-xr-xr-x  2 root root 195392 Jan  1  1970 bccmd
-r-xr-xr-x  2 root root  43400 Jan  1  1970 bluemoon
-r-xr-xr-x  2 root root 166744 Jan  1  1970 bluetoothctl
lrwxrwxrwx 11 root root     31 Jan  1  1970 bluetoothd -> ../libexec/bluetooth/bluetoothd
lrwxrwxrwx 11 root root     20 Jan  1  1970 bluez-list-devices -> ../test/list-devices
lrwxrwxrwx 11 root root     25 Jan  1  1970 bluez-monitor-bluetooth -> ../test/monitor-bluetooth
lrwxrwxrwx 11 root root     20 Jan  1  1970 bluez-simple-agent -> ../test/simple-agent
lrwxrwxrwx 11 root root     20 Jan  1  1970 bluez-test-adapter -> ../test/test-adapter
lrwxrwxrwx 11 root root     19 Jan  1  1970 bluez-test-device -> ../test/test-device
lrwxrwxrwx 11 root root     24 Jan  1  1970 bluez-test-thermometer -> ../test/test-thermometer
-r-xr-xr-x  2 root root  33944 Jan  1  1970 btattach
-r-xr-xr-x  2 root root 666392 Jan  1  1970 btmon
-r-xr-xr-x  2 root root  17824 Jan  1  1970 hex2hcd
-r-xr-xr-x  2 root root 100048 Jan  1  1970 l2ping
-r-xr-xr-x  2 root root 118416 Jan  1  1970 l2test
-r-xr-xr-x  2 root root 109768 Jan  1  1970 mpris-proxy
lrwxrwxrwx 11 root root     26 Jan  1  1970 obexd -> ../libexec/bluetooth/obexd
-r-xr-xr-x  2 root root 153888 Jan  1  1970 rctest
```

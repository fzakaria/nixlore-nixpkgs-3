From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[New_Package_Request]_Create_Now_CLI_for_Linux_=E2=80=94_and_if?= =?utf-8?q?_possible_for_other_supported_operating_system(s)?=
Date: Tue, 06 Mar 2018 21:19:52 +0000
Message-ID: <36395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36395
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it's close to impossible to install the [Zeit's Now CLI](https://zeit.co/download#now-cli/) via `npm install -g now` (I get the "defeats the purpose of Nix by polluting the global namespace rhetoric"):

```shell
gorre@uplink: ~ $ npm install -g now
npm WARN checkPermissions Missing write access to /nix/store/s29q2s4g19sara2pv983qksqdr2qpz14-nodejs-8.9.4/lib/node_modules
npm ERR! path /nix/store/s29q2s4g19sara2pv983qksqdr2qpz14-nodejs-8.9.4/lib/node_modules
npm ERR! code EACCES
npm ERR! errno -13
npm ERR! syscall access
npm ERR! Error: EACCES: permission denied, access '/nix/store/s29q2s4g19sara2pv983qksqdr2qpz14-nodejs-8.9.4/lib/node_modules'
npm ERR!  { Error: EACCES: permission denied, access '/nix/store/s29q2s4g19sara2pv983qksqdr2qpz14-nodejs-8.9.4/lib/node_modules'
npm ERR!   stack: 'Error: EACCES: permission denied, access \'/nix/store/s29q2s4g19sara2pv983qksqdr2qpz14-nodejs-8.9.4/lib/node_modules\'',
npm ERR!   errno: -13,
npm ERR!   code: 'EACCES',
npm ERR!   syscall: 'access',
npm ERR!   path: '/nix/store/s29q2s4g19sara2pv983qksqdr2qpz14-nodejs-8.9.4/lib/node_modules' }
npm ERR!
npm ERR! Please try running this command again as root/Administrator.

npm ERR! A complete log of this run can be found in:
npm ERR!     /home/gorre/.npm/_logs/2018-03-06T20_59_39_729Z-debug.log
```

...it would be nice to have a package for Zeit's Now CLI.

I'm not sure if people specify the operating system, but I'm not using NixOS. I'm using Linux — specifically Arch. I can actually use `pacman` but I like the Nix Package Manager!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36395

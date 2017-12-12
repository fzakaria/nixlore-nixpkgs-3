From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bumblebee: primus bridge not available for optirun on NixOS
Date: Tue, 12 Dec 2017 20:47:55 +0000
Message-ID: <32613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32613
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`primusrun` is supposedly obsolete (although I see no reason to properly remove it) now that `optirun` can use `primus` as a 'bridge'. Some distros advise users to prefer `optirun`, since apparently it can handle both use cases. This functionality should be available to NixOS users, but `optirun -b primus <application cmd>` reports that the Primus bridge is unavailable.

### Steps to reproduce
Try launching anything using `optirun` and the primus bridge, e.g., `glxinfo` with `optirun -b primus glxinfo`.

## Technical details

(I'm away from my computer at the moment, but the system I'm using Bumblebee on runs NixOS 17.09. I don't think the specific hardware is relevant.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32613

From: "timbess" <timbess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 18.09: Stable nvidia drivers not compatible with RTX 2070
Date: Sun, 09 Dec 2018 00:34:57 +0000
Message-ID: <51768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51768
X-GitHub-Login: timbess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://github.com/NixOS/nixpkgs/blob/6a3f5bcb061e1822f50e299f5616a0731636e4e7/pkgs/os-specific/linux/nvidia-x11/default.nix#L20
On 18.09 the stable driver version is 390.87 and there is no newer beta version set. I understand it's probably safer to use older driver versions in a stable release, but is there any way we can add `410` in as a beta for 18.09? I have an RTX 2070 which has currently forced me to switch to the unstable channel and now other things are broken as a result (but the drivers work great!). It would be awesome if I could just use newer drivers without having to upgrade everything to the unstable channel.

Thanks for the awesome work guys, really loving the experience so far.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51768

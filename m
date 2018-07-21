From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark-gtk: 2.6.1 -> 2.6.2
Date: Sat, 21 Jul 2018 19:09:56 +0000
Message-ID: <43904.c406817470@nixpkgs.nixlore.dev>
In-Reply-To: <43904@nixpkgs.nixlore.dev>
References: <43904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43904#issuecomment-406817470
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43904&attempt_id=245558ab-91ad-4ec2-bdfa-9ae989ab6144)

Attempted: wireshark-gtk

Partial log (click to expand)
```
Hunk #1 succeeded at 176 (offset -156 lines).
Hunk #2 succeeded at 565 (offset -175 lines).
Hunk #3 succeeded at 804 (offset -204 lines).
applying patch /nix/store/scwzi9ymp5fw630c1x1vqx81hv815vk1-cmake.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 7 with fuzz 1 (offset -12 lines).
Hunk #2 FAILED at 41.
1 out of 2 hunks FAILED -- saving rejects to file CMakeLists.txt.rej
builder for '/nix/store/42x5zlqcrljy1shi7d50mp8zpfsnc8np-wireshark-gtk-2.6.2.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/42x5zlqcrljy1shi7d50mp8zpfsnc8np-wireshark-gtk-2.6.2.drv' failed
```

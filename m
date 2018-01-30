From: "evelant" <evelant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.10 -> 17.40
Date: Tue, 30 Jan 2018 22:23:50 +0000
Message-ID: <33685.c361755211@nixpkgs.nixlore.dev>
In-Reply-To: <33685@nixpkgs.nixlore.dev>
References: <33685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33685#issuecomment-361755211
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood sorry it took so long for me to get back to you. Version 17.10 builds fine on unstable for me but I still have the issue where I can log in with sddm but then get booted right back to it (plasma fails to start).

uname -a
`Linux nixos 4.9.78 #1-NixOS SMP Tue Jan 23 18:57:10 UTC 2018 x86_64 GNU/Linux`

Here is output from modinfo amdgpu
https://pastebin.com/8eyg77x7

Here is some output from journalctl -r. 
https://pastebin.com/YF3BvZvS

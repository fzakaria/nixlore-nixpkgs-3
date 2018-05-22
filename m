From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flex does not install libfl.{a,so}
Date: Tue, 22 May 2018 14:14:24 +0000
Message-ID: <40918.c391006178@nixpkgs.nixlore.dev>
In-Reply-To: <40918@nixpkgs.nixlore.dev>
References: <40918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40918#issuecomment-391006178
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess that you have installed flex with `nix-env`: this won't work. See https://nixos.wiki/wiki/FAQ/Libraries
Try compiling inside `nix-shell -p flex` instead.

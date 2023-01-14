From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No manual entry for nixos-rebuild without the nixos manual service enabled
Date: Sat, 14 Jan 2023 15:27:23 +0000
Message-ID: <37282.c1382822415@nixpkgs.nixlore.dev>
In-Reply-To: <37282@nixpkgs.nixlore.dev>
References: <37282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37282#issuecomment-1382822415
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone is confused about `services.nixosManual.enable` being gone: the option you need to have a man page for `nixos-rebuild` is now `documentation.nixos.enable`.

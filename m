From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `VBoxManage hostonlyif remove <adapter>` fails silently, causing `vagrant up` to fail
Date: Wed, 19 Apr 2017 09:08:24 +0000
Message-ID: <25014.c295177045@nixpkgs.nixlore.dev>
In-Reply-To: <25014@nixpkgs.nixlore.dev>
References: <25014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25014#issuecomment-295177045
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that this was caused by having both `virtualisation.virtualbox.host.enable = true;` as well as `nix-env -i virtualbox`

From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration dies on line 326
Date: Mon, 26 Oct 2015 06:19:27 +0000
Message-ID: <10261.c151037635@nixpkgs.nixlore.dev>
In-Reply-To: <10261@nixpkgs.nixlore.dev>
References: <10261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10261#issuecomment-151037635
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think the main solution is to make sure the initrd mounts /nix/store read-only, something that switches it r/w to r/o is causing the problem, so no switch would solve it

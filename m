From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS and changing nameservers in configuration.nix
Date: Fri, 29 Jul 2016 07:07:14 +0000
Message-ID: <6830.c236110159@nixpkgs.nixlore.dev>
In-Reply-To: <6830@nixpkgs.nixlore.dev>
References: <6830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6830#issuecomment-236110159
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the case of dns servers, you could provide an alternative /etc/resolv.conf for the chroot'd builds that should have network access, then the host resolv.conf wont change and will remain atomic

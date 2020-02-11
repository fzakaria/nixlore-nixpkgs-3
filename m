From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/locate: don't create /var/cache
Date: Tue, 11 Feb 2020 11:02:21 +0000
Message-ID: <79022.c584581738@nixpkgs.nixlore.dev>
In-Reply-To: <79022@nixpkgs.nixlore.dev>
References: <79022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79022#issuecomment-584581738
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 

```
grep -R /var/cache /etc/tmpfiles.d
                                                                                                                                                                            
/etc/tmpfiles.d/var.conf:d /var/cache 0755 - - -
/etc/tmpfiles.d/nixos.conf:d /var/cache/lightdm 0711 root lightdm -
/etc/tmpfiles.d/nixos.conf:d /var/cache 0755 root root -
/etc/tmpfiles.d/systemd.conf:d /var/cache/private 0700 root root -

```

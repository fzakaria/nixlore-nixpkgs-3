From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot2: added ssl_dh using security.dhparams
Date: Tue, 08 May 2018 13:05:43 +0000
Message-ID: <39507.c387395449@nixpkgs.nixlore.dev>
In-Reply-To: <39507@nixpkgs.nixlore.dev>
References: <39507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39507#issuecomment-387395449
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar your observation is correct and i think that dovecot will then have a runtime breakage

however, in `nixcloud.email` we cover both types of setup and when you decide to backport it we just adapt and whoever runs a mailserver on top of nixpkgs WILL be able to handle this breakage and possibly even welcome it. your choice.

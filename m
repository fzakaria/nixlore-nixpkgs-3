From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `who` and `w` doesn't show the X session and X consoles when using slim or SDDM for DM
Date: Tue, 04 Oct 2016 12:47:22 +0000
Message-ID: <19220.c251377786@nixpkgs.nixlore.dev>
In-Reply-To: <19220@nixpkgs.nixlore.dev>
References: <19220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19220#issuecomment-251377786
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my guess is, that logind does not update utmp.
**Update** ok, just read that this usually done by pam/login.

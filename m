From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot2: added ssl_dh using security.dhparams
Date: Tue, 08 May 2018 12:54:49 +0000
Message-ID: <39507.c387392447@nixpkgs.nixlore.dev>
In-Reply-To: <39507@nixpkgs.nixlore.dev>
References: <39507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39507#issuecomment-387392447
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the other hand _this_ change is not fully backwards compatible because before people have probably specified `ssh_dh` in their extra configuration -- suddenly they have different values coming from them and from this change. Not sure this is a good idea after all.

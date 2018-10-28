From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS setuid wrapper prevent running sudo in user namespace
Date: Sun, 28 Oct 2018 06:21:02 +0000
Message-ID: <42117.c433679883@nixpkgs.nixlore.dev>
In-Reply-To: <42117@nixpkgs.nixlore.dev>
References: <42117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42117#issuecomment-433679883
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this breaks with all security wrappers, not just sudo (just duped with `su` in #49100)

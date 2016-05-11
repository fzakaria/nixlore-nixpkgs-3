From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsnapshot service: Avoid package rebuild, create+use /etc/rsnapshot.conf
Date: Wed, 11 May 2016 23:32:06 +0000
Message-ID: <10988.c218620393@nixpkgs.nixlore.dev>
In-Reply-To: <10988@nixpkgs.nixlore.dev>
References: <10988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10988#issuecomment-218620393
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus: Mm, I'd assumed that something like that wouldn't work, given how it'd been done in the derivation originally, but clearly that was a mistake. Thanks for your investigative work; I've changed the relevant commit to match and tested it.

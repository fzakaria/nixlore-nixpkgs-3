From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor pam-u2f: add keysPath, verbose, fix docs about u2f_keys path
Date: Wed, 03 May 2017 00:35:42 +0000
Message-ID: <11886.c298798579@nixpkgs.nixlore.dev>
In-Reply-To: <11886@nixpkgs.nixlore.dev>
References: <11886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11886#issuecomment-298798579
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tomasz Czyż <notifications@github.com> writes:
> Please review :)

I got around to testing this today. It seems to work for the initial
login and password prompts, but for some reason it breaks systemd user
services...

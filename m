From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undervolt: service contains "unrecognized arguments"
Date: Wed, 10 Jul 2019 13:50:01 +0000
Message-ID: <64475.c510069344@nixpkgs.nixlore.dev>
In-Reply-To: <64475@nixpkgs.nixlore.dev>
References: <64475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64475#issuecomment-510069344
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm! Your one doesn't have the two spaces on the final line after the last `\`.
~~I guess this causes `systemd` to run the continuation over the two empty lines following.~~
Or did you run that output through an editor that stripped the trailing whitespace?

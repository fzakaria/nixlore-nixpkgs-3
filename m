From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Simplify fetchurl assertion logic.
Date: Fri, 19 Feb 2016 09:12:00 +0000
Message-ID: <13111.c186124618@nixpkgs.nixlore.dev>
In-Reply-To: <13111@nixpkgs.nixlore.dev>
References: <13111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13111#issuecomment-186124618
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'll do that. ~~Currently the `url` is ignored if `urls` is nonempty.~~

EDIT: Oh, I totally had it backwards in my head, too. I'll reword my commit message.

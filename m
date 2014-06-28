From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Is sl unfree or too free ? (licensing issue)
Date: Sat, 28 Jun 2014 13:20:16 +0000
Message-ID: <3072.c47427173@nixpkgs.nixlore.dev>
In-Reply-To: <3072@nixpkgs.nixlore.dev>
References: <3072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3072#issuecomment-47427173
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@silverhook an attribute directly on the license data would be more Nix-style than a list of licenses elsewhere. I suppose that's what "group" means. My opinion, but also #2999.

@vcunat In case we later decide to add some attributes, I suggest we put all descriptions in `lib.licenses` even if only one derivation refers to it, to avoid grepping like crazy. I don't see any reason to avoid "polluting" `lib.licenses` with rare licenses. Perhaps someone disagrees ?

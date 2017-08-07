From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial-builders: use shellcheck instead of 'sh -n'
Date: Mon, 07 Aug 2017 11:10:55 +0000
Message-ID: <28001.c320636209@nixpkgs.nixlore.dev>
In-Reply-To: <28001@nixpkgs.nixlore.dev>
References: <28001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28001#issuecomment-320636209
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  because it necessitates a mass rebuild

That's not a problem because then it just goes via staging.

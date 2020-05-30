From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add python packages: pyensembl and its dependencies, gffutils, pyBigWig
Date: Sat, 30 May 2020 09:41:34 +0000
Message-ID: <87551.r421392871@nixpkgs.nixlore.dev>
In-Reply-To: <87551@nixpkgs.nixlore.dev>
References: <87551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87551#pullrequestreview-421392871
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please ensure the modules are somehow tested. Maybe supporting the unit tests is too much, but we have the `pythonImportsCheckHook` so you could do import checks at least.

Also, remove empty lists and strings.

Finally, will you maintain the new packages?

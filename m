From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.XMLTwig: install xml_grep
Date: Sat, 29 Feb 2020 16:48:23 +0000
Message-ID: <77558.c592964853@nixpkgs.nixlore.dev>
In-Reply-To: <77558@nixpkgs.nixlore.dev>
References: <77558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77558#issuecomment-592964853
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the xml_spellcheck tool won't work with this as it references aspell. There may or may not be issues with other tools too, xml_spellcheck was the only one I noticed after briefly looking.

Fair enough, reduced the scope of the PR to just `xml_grep`, which is the one I was interested in. That one definitely works for me.

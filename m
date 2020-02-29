From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.XMLTwig: install xml_grep
Date: Sat, 29 Feb 2020 16:36:18 +0000
Message-ID: <77558.r366806889@nixpkgs.nixlore.dev>
In-Reply-To: <77558@nixpkgs.nixlore.dev>
References: <77558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77558#pullrequestreview-366806889
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@raboof the `xml_spellcheck` tool won't work with this as it references `aspell`. There may or may not be issues with other tools too, `xml_spellcheck` was the only one I noticed after briefly looking.

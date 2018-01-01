From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Update a bunch (148+) of homepages (permanent redirect problems as found by repology)
Date: Mon, 01 Jan 2018 13:30:03 +0000
Message-ID: <33263.c354653474@nixpkgs.nixlore.dev>
In-Reply-To: <33263@nixpkgs.nixlore.dev>
References: <33263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33263#issuecomment-354653474
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a hard choice, with regards to the contributing guidelines, whether to make a huge commit, or one commit per URL. It can be argued both ways!

 * One commit per change, using the appropriate commit naming rules. This "pollutes" the global history, but makes each change an easy to understand, logical change, with regards to the history of that file.
 * One big commit, has a more generic commit message, but does not "pollute" the global history. This does make the change way bigger, making a file's local history weirder to understand when glancing at it. One big commit makes it inconvenient to explain each change with the *exact* problems fixed.

For this particular problem fixer, the permanent redirects, it is expected that the next time the script is used, a really low number of changes will need to be done, making many commits much more palatable.

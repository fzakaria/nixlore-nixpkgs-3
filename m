From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcatcher: 0.6.5 -> 0.7.1
Date: Mon, 25 Mar 2019 01:09:30 +0000
Message-ID: <56575.c476022211@nixpkgs.nixlore.dev>
In-Reply-To: <56575@nixpkgs.nixlore.dev>
References: <56575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56575#issuecomment-476022211
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zarelit looking good. I just built your branch locally and ran it on NixOS stable, all good. Tested both the executable files provided and everything functioned as expected.

Do you have any interest in adding a module for this? A module would be pretty convenient for test boxes, plus a NixOS test would make confirmation the package is working automatic and easier for merging.

From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add node.js to nixpkgs manual's "Support for specific programming languages" section
Date: Thu, 15 Sep 2016 17:41:02 +0000
Message-ID: <18609.c247398295@nixpkgs.nixlore.dev>
In-Reply-To: <18609@nixpkgs.nixlore.dev>
References: <18609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18609#issuecomment-247398295
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the entries in the document `doc/languages-frameworks/index.xml` have a comment like
``` xml
<xi:include href="r.xml" /> <!-- generated from ../../pkgs/development/r-modules/README.md  -->
```
Should I enhance the README.md in `pkgs/development/node-packages` and then generate the XML file? Can anyone clue me in to how they're generated?

From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: add node.js to languages & frameworks
Date: Thu, 22 Sep 2016 21:08:56 +0000
Message-ID: <18798.c249028512@nixpkgs.nixlore.dev>
In-Reply-To: <18798@nixpkgs.nixlore.dev>
References: <18798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18798#issuecomment-249028512
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman Doesn't look like it?
```
  <xi:include href="idris.xml" /> <!-- generated from ../../pkgs/development/idris-modules/README.md  --> 
```
Also, when I do
```
nix-build -K doc
```
the manual includes the content of the Markdown file, which I assume it converted to docbook (that's what this PR is supposed to do!)

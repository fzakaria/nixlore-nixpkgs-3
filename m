From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: warn on GitHub/GitLab ref archives
Date: Fri, 29 Dec 2017 21:31:29 +0000
Message-ID: <32999.c354502772@nixpkgs.nixlore.dev>
In-Reply-To: <32999@nixpkgs.nixlore.dev>
References: <32999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32999#issuecomment-354502772
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT3: not a mass rebuild :-)  They're fixed-output derivations, and the output is kept the same.  (Derivation hash changes, but output path is the same and the change doesn't "propagate".)

*I would fear potential for increasing evaluation time, in case it was an evaluation check.*

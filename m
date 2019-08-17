From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lua fails to build when cross-compiling
Date: Sat, 17 Aug 2019 18:50:02 +0000
Message-ID: <66742.c522261798@nixpkgs.nixlore.dev>
In-Reply-To: <66742@nixpkgs.nixlore.dev>
References: <66742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66742#issuecomment-522261798
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can certainly import whole nixpkgs into a let-binding with differently passed parameters (system and crossSystem in this case) and use attributes from there, though I'm not sure what's the best-practice way of doing that... but `import <nixpkgs> { parameters }` should work fine IIRC.

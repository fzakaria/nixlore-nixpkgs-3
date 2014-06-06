From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add system.unsafeOverrides to quick replace system dependencies
Date: Fri, 06 Jun 2014 13:03:01 +0000
Message-ID: <2837.c45333886@nixpkgs.nixlore.dev>
In-Reply-To: <2837@nixpkgs.nixlore.dev>
References: <2837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2837#issuecomment-45333886
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not impure either, in fact it's perfectly pure. I'd go for something like "adhocOverrides" or "adhocPackageSubstitutions".

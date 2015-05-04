From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] patch-headers: Add fixup hook
Date: Mon, 04 May 2015 07:24:01 +0000
Message-ID: <7681.c98607551@nixpkgs.nixlore.dev>
In-Reply-To: <7681@nixpkgs.nixlore.dev>
References: <7681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7681#issuecomment-98607551
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I'm working on the fix for .la and .pc files now. The problem with propagatedBuildInputs is that it becomes hard to follow exactly what dependencies a package is using when you have lots of propagatedBuildInputs from dependencies.

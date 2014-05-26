From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpc: propable fix for x86_64-darwin build error
Date: Mon, 26 May 2014 19:36:47 +0000
Message-ID: <2761.c44213348@nixpkgs.nixlore.dev>
In-Reply-To: <2761@nixpkgs.nixlore.dev>
References: <2761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2761#issuecomment-44213348
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, let's try it. Pushed with a syntactic change. Some packages seemed also to need `-lintl` on darwin, we'll see.

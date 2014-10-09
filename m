From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibcLocales: cleaner environment handling
Date: Thu, 09 Oct 2014 09:41:29 +0000
Message-ID: <4425.c58485627@nixpkgs.nixlore.dev>
In-Reply-To: <4425@nixpkgs.nixlore.dev>
References: <4425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4425#issuecomment-58485627
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. Might be a bit cleaner to introduce and use a variable like `libcLocales` to prevent confusion (otherwise people might think something depends on Glibc when it doesn't).

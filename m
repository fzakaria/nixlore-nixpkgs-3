From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singular: Fix ntl dependency
Date: Tue, 24 Apr 2018 07:19:43 +0000
Message-ID: <39370.c383829388@nixpkgs.nixlore.dev>
In-Reply-To: <39370@nixpkgs.nixlore.dev>
References: <39370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39370#issuecomment-383829388
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed the following line in the build log:

> ./configure: line 9572: /usr/bin/file: No such file or directory

Don't think that's a problem however.

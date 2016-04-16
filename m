From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow spaces in variables set through makeWrapperArgs
Date: Sat, 16 Apr 2016 23:03:17 +0000
Message-ID: <14753.c210921160@nixpkgs.nixlore.dev>
In-Reply-To: <14753@nixpkgs.nixlore.dev>
References: <14753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14753#issuecomment-210921160
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be OK on darwin - even if things are explicitly using /bin/sh, that is bash 3.2.57 on MacOS and ought to be new enough to support these features.

From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender 2.8 fails to build with cudaSupport = true;
Date: Fri, 30 Aug 2019 16:15:48 +0000
Message-ID: <67646.c526661072@nixpkgs.nixlore.dev>
In-Reply-To: <67646@nixpkgs.nixlore.dev>
References: <67646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67646#issuecomment-526661072
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't post screenshots of text unless there is a good reason. And fill in the issue template! The least you could do is provide the actual build command you used.

The log doesn't appear to contain any error message; you should be able to get a more informative build log with a verbose make. Use `blender.overrideAttrs(s: { VERBOSE = 1; })`

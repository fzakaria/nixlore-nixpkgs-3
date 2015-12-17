From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang calls readlink on PATH
Date: Thu, 17 Dec 2015 22:51:34 +0000
Message-ID: <6447.c165607078@nixpkgs.nixlore.dev>
In-Reply-To: <6447@nixpkgs.nixlore.dev>
References: <6447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6447#issuecomment-165607078
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened the PR after verifying that it is reproducible without involving GHC or anything complicated at all.

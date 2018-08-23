From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerabilities in ghostscript and imagemagick
Date: Thu, 23 Aug 2018 11:33:58 +0000
Message-ID: <45458.c415383510@nixpkgs.nixlore.dev>
In-Reply-To: <45458@nixpkgs.nixlore.dev>
References: <45458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45458#issuecomment-415383510
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I guess bottlenecking all the external access through a compatibility layer that is replaced with `return 0;` when `-dSAFER` is specified might work in the long term, but without familiarity with the codebase I cannot say if it is a lot of work or a huge amount of work.

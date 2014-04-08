From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set allowUnfree to false by default
Date: Tue, 08 Apr 2014 18:44:16 +0000
Message-ID: <2134.c39885950@nixpkgs.nixlore.dev>
In-Reply-To: <2134@nixpkgs.nixlore.dev>
References: <2134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2134#issuecomment-39885950
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So something like this commit? https://github.com/vcunat/nixpkgs/commit/34f0e50878e5f0a910389e9b10b9ac024820b6a5

BTW, I believe all similar `throw`s should indicate how to override these checks. Shall I prepare a similar commit for that?

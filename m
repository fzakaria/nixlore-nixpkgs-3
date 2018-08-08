From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils and gcc manpages hidden by wrappers
Date: Wed, 08 Aug 2018 16:41:02 +0000
Message-ID: <43547.c411472499@nixpkgs.nixlore.dev>
In-Reply-To: <43547@nixpkgs.nixlore.dev>
References: <43547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43547#issuecomment-411472499
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think #44558 actually fixes this. At least I can see both `man` and `info` for both `gcc` and `ld` in a minimal NixOS VM.

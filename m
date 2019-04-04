From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: If you call wrapProgram twice on the same program, it breaks
Date: Thu, 04 Apr 2019 09:36:29 +0000
Message-ID: <11586.c479825536@nixpkgs.nixlore.dev>
In-Reply-To: <11586@nixpkgs.nixlore.dev>
References: <11586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11586#issuecomment-479825536
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not fixed yet - on Darwin and Solaris, a shebang can't point to a script. `makeWrapper` should parse and short circuit wrappers. Or https://github.com/NixOS/nixpkgs/issues/11133#issuecomment-479823543

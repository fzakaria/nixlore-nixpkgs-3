From: "clkamp" <clkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub fails when the repo starts with "dot"
Date: Fri, 14 Feb 2020 11:39:58 +0000
Message-ID: <80109.c586239385@nixpkgs.nixlore.dev>
In-Reply-To: <80109@nixpkgs.nixlore.dev>
References: <80109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80109#issuecomment-586239385
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would require changes in `fetchzip`, but I don't know if there is some package which depends on `fetchzip` ignoring directories starting with a dot.

If that's not the case I could prepare a patch.

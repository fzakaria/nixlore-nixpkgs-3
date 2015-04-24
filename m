From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Errors in hooks (such as postUnpack) get ignored
Date: Fri, 24 Apr 2015 14:39:37 +0000
Message-ID: <7524.c95951088@nixpkgs.nixlore.dev>
In-Reply-To: <7524@nixpkgs.nixlore.dev>
References: <7524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7524#issuecomment-95951088
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  So it would make more sense to leave the call for the hook inside of the if statement but pass a `-e` option to the subshell the executes the hook.

But based on the comment I linked above, I thought that if we're inside the if statement, then the `-e` option will not have any effect, even if we run it inside a subshell?

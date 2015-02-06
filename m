From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper around clang doesn't suppress default search paths
Date: Fri, 06 Feb 2015 14:16:42 +0000
Message-ID: <6164.c73242191@nixpkgs.nixlore.dev>
In-Reply-To: <6164@nixpkgs.nixlore.dev>
References: <6164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6164#issuecomment-73242191
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this turns on how small/hard the patch is. If it's as trivial as the gcc one is (or was when I last checked), let's just do the patch. Otherwise we can move that in to cc-wrapper.

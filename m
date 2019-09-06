From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: No longer use vendored dependencies
Date: Fri, 06 Sep 2019 08:52:11 +0000
Message-ID: <68189.c528771473@nixpkgs.nixlore.dev>
In-Reply-To: <68189@nixpkgs.nixlore.dev>
References: <68189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68189#issuecomment-528771473
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, the wtf project renamed the binary from `wtf` to `wtfutil`. I could not easily see how I can change the binary too, short of just renaming it in the postBuild.

Renaming it in `postBuild` should work.

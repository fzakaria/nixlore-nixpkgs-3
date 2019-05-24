From: "dhruvio" <dhruvio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk{2,3}-x11 fails to build on Darwin
Date: Fri, 24 May 2019 17:27:59 +0000
Message-ID: <61891.c495720719@nixpkgs.nixlore.dev>
In-Reply-To: <61891@nixpkgs.nixlore.dev>
References: <61891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61891#issuecomment-495720719
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's still not working on macOS without the workaround. I think the problem has to do with the way the `vim_configurable` package was defined. I'll create another ticket. Thanks @smaret

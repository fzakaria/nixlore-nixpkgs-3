From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openRA: Crash on start
Date: Sun, 15 May 2016 15:06:03 +0000
Message-ID: <15456.c219291014@nixpkgs.nixlore.dev>
In-Reply-To: <15456@nixpkgs.nixlore.dev>
References: <15456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15456#issuecomment-219291014
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, should be redirect stderr and not stdout, yep. But why is it empty after fixing that? try just running it without redirecting and see if you get something on the console.

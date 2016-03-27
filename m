From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skype: use clang-built qt4 to fix segfault
Date: Sun, 27 Mar 2016 12:49:08 +0000
Message-ID: <14246.c202057488@nixpkgs.nixlore.dev>
In-Reply-To: <14246@nixpkgs.nixlore.dev>
References: <14246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14246#issuecomment-202057488
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I've fixed this now, for some reason I thought that `qt4 = qt4-clang` would do the right thing when it obviously wouldn't.

Testing this again just to be sure, unticked the box for now.

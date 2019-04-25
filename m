From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: disable tests on darwin
Date: Thu, 25 Apr 2019 13:36:37 +0000
Message-ID: <60193.c486675655@nixpkgs.nixlore.dev>
In-Reply-To: <60193@nixpkgs.nixlore.dev>
References: <60193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60193#issuecomment-486675655
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah these tests usually assume we aren’t headless. This should override it but i’m not sure if it works:

https://github.com/GPGTools/pinentry-mac/blob/master/Source/main.m#L71

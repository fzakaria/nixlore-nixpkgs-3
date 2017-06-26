From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8_3_16_14: fix OS X build by passing deployment version
Date: Mon, 26 Jun 2017 09:20:41 +0000
Message-ID: <26772.c311007203@nixpkgs.nixlore.dev>
In-Reply-To: <26772@nixpkgs.nixlore.dev>
References: <26772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26772#issuecomment-311007203
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Could we consider merging the initial commit as a way to fix the xcode build at least? Changing the build to handle GNU libtool and whatnot may be a worthy goal, but it's certainly out of my reach right now, and the initial commit seems to be a clear improvement of the current state.

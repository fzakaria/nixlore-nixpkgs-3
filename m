From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating, fixing and improving dmd
Date: Tue, 01 Aug 2017 15:49:33 +0000
Message-ID: <27743.c319412168@nixpkgs.nixlore.dev>
In-Reply-To: <27743@nixpkgs.nixlore.dev>
References: <27743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27743#issuecomment-319412168
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to verify that 740d763 contains the problem commit. Don't know the exact commit which broke the build of gcc-5.4.0.

@edolstra @Ericson2314 Any ideas? My guess is it's a change in the CC-wrapper stuff but don't know much about the nixpkgs structure.

I am currently building with reverted 47821f1cf0cd853d3d3dfea9259e02fea2766327 on my Mac Mini but building takes ages. :-(

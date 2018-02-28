From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 1.7.1 -> 1.9.2
Date: Wed, 28 Feb 2018 19:31:32 +0000
Message-ID: <36079.c369355494@nixpkgs.nixlore.dev>
In-Reply-To: <36079@nixpkgs.nixlore.dev>
References: <36079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36079#issuecomment-369355494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36079&attempt_id=e013b7a5-90b8-40c4-b08f-117a4cda524c)

Partial log (click to expand)
```
[4734/17378] CXX obj/third_party/icu/bundled_icui18n/unesctrn.o
[4735/17378] CXX obj/third_party/icu/bundled_icuuc/locutil.o
[4736/17378] CXX obj/third_party/icu/bundled_icuuc/sharedobject.o
[4737/17378] CXX obj/third_party/icu/bundled_icui18n/uni2name.o
[4738/17378] CXX obj/third_party/icu/bundled_icuuc/locdspnm.o
[4739/17378] CXX obj/third_party/icu/bundled_icuuc/locresdata.o
building of '/nix/store/pwq8dpxp76ka2jri87bdhn2hclq3l5q7-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/krr0hsccgripd50gxfr4lznn5qdlnlgr-python3.6-PyQt-5.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/18xmwn76lrmx8l2130ggvqjx0yqskcx3-urh-1.9.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/18xmwn76lrmx8l2130ggvqjx0yqskcx3-urh-1.9.2.drv' failed
```

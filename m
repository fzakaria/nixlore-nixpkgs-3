From: "apteryks" <apteryks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Thu, 18 Nov 2021 05:24:11 +0000
Message-ID: <16779.c972550105@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-972550105
X-GitHub-Login: apteryks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm quite confident that it didn't solve the whole problem. An approach like libcapsule might. (see the last linked issue)

Specifically about https://github.com/NixOS/nixpkgs/issues/31189, did it "not solve the whole problem", or did it cause it?  Seems that if you previously were linking purely to mesa you would not have hit that issue, right?

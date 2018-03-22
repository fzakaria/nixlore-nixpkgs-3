From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium update on NixOS 17.09 breaks Ctrl-C (copy)
Date: Thu, 22 Mar 2018 03:27:51 +0000
Message-ID: <37314.c375167889@nixpkgs.nixlore.dev>
In-Reply-To: <37314@nixpkgs.nixlore.dev>
References: <37314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37314#issuecomment-375167889
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here on 17.09. Before I saw this issue on Github, I filed a bug report upstream:
https://bugs.chromium.org/p/chromium/issues/detail?id=823804

However, I hadn't realized that this seems to be a NixOS-specific issue nor had I realized that nixpkgs applies a bunch of patches on top of Chromium. So I am guessing that this is probably some broken patch on nixpkgs and that the upstream bug report will be ignored.

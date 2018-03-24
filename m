From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "texlive-bin" fails to build in recent evaluation on Darwin
Date: Sat, 24 Mar 2018 22:51:11 +0000
Message-ID: <37719.c375930681@nixpkgs.nixlore.dev>
In-Reply-To: <37719@nixpkgs.nixlore.dev>
References: <37719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37719#issuecomment-375930681
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lnl7 thanks! I'll try adding -std=c++11 to texlive. It probably should go in the pkgconfig for poppler though (upstream).

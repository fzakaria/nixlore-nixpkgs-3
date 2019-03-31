From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iterm2: fix build
Date: Sun, 31 Mar 2019 02:01:26 +0000
Message-ID: <58517.c478304928@nixpkgs.nixlore.dev>
In-Reply-To: <58517@nixpkgs.nixlore.dev>
References: <58517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58517#issuecomment-478304928
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like iTerm 2's build requires ibtool. I think there is no open source implementation of ibtool we can use for Xcode-less environments. So even if we switch to xcbuild, Xcode's proprietary toolchain is still required.

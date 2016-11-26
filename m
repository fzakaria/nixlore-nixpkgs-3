From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs macport version fix
Date: Sat, 26 Nov 2016 01:51:37 +0000
Message-ID: <20706.c263038327@nixpkgs.nixlore.dev>
In-Reply-To: <20706@nixpkgs.nixlore.dev>
References: <20706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20706#issuecomment-263038327
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley The reason we need it is because of some 10.9 specific things that emacs-mac is using. You can try compiling ```src/macappkit.m``` without the defines to see what I mean. It should be completely harmless.

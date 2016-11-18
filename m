From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Kdepim 16.08
Date: Fri, 18 Nov 2016 15:47:35 +0000
Message-ID: <20531.c261564252@nixpkgs.nixlore.dev>
In-Reply-To: <20531@nixpkgs.nixlore.dev>
References: <20531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20531#issuecomment-261564252
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to strace, kmail looks in `/nix/store/<HASH>-qtbase-5.6.1-1/libexec` and `/nix/store/<HASH>-kdepim-16.08.2/bin` for `QtWebEngineProcess`. Extending `PATH` or `LIBEXEC_PATH` does not help.

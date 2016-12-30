From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: fix library path
Date: Fri, 30 Dec 2016 22:29:21 +0000
Message-ID: <21514.c269830098@nixpkgs.nixlore.dev>
In-Reply-To: <21514@nixpkgs.nixlore.dev>
References: <21514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21514#issuecomment-269830098
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 You mean where `NIX_LDFLAGS` is used? Look at our compiler wrappers, specifically `pkgs/build-support/cc-wrapper/ld-wrapper.sh`.

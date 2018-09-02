From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation doesn't propagate passthru which was added by `extendDerivation`
Date: Sun, 02 Sep 2018 15:25:24 +0000
Message-ID: <45933.c417938461@nixpkgs.nixlore.dev>
In-Reply-To: <45933@nixpkgs.nixlore.dev>
References: <45933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45933#issuecomment-417938461
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the same thing happen with `.overrideAttrs` in place of `overrideDerivation`?

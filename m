From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python attempts to import incorrect script because of wrappGapps rename
Date: Tue, 30 May 2017 06:34:33 +0000
Message-ID: <26225.c304787238@nixpkgs.nixlore.dev>
In-Reply-To: <26225@nixpkgs.nixlore.dev>
References: <26225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26225#issuecomment-304787238
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/commit/c10af9e744c91dff1ccc07a52a0b57d1e4d339f3 wrappers should only be created in `$out/bin` and not elsewhere and so you wouldn't run into this issue. I see you are using unstable here. Do you intend to contribute this package to unstable? If so, test against master/unstable and not stable.

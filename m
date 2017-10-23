From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ltk: fix haskell-gi-overloading dependency
Date: Mon, 23 Oct 2017 12:37:07 +0000
Message-ID: <30462.c338644869@nixpkgs.nixlore.dev>
In-Reply-To: <30462@nixpkgs.nixlore.dev>
References: <30462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30462#issuecomment-338644869
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jailbreaking `ltk` and `leksah` for the `haskell-gi-overloading` dependency and disabling tests for `leksah-server` did the trick. I was able to successfully built and ran `leksah`.

@peti, can you have a look, too?

From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dump1090: 2014-10-31 -> 3.7.1
Date: Sun, 01 Dec 2019 15:32:32 +0000
Message-ID: <74771.c560121664@nixpkgs.nixlore.dev>
In-Reply-To: <74771@nixpkgs.nixlore.dev>
References: <74771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74771#issuecomment-560121664
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The flight aware dump1090 is the definitely the better version. It is worth mentioning that this version does not have an internal web server anymore, which is a breaking change. Given that the derivation has been untouched since 2014 it is probably safe to assume that this will not affect too many users. Would you mind putting a comment in the release notes?

Good point! I'll add a commit adding a blurb to the release notes to this PR later.

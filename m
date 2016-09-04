From: "moyamo" <moyamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exec -a broken on coreutils
Date: Sun, 04 Sep 2016 18:42:26 +0000
Message-ID: <17267.c244621343@nixpkgs.nixlore.dev>
In-Reply-To: <17267@nixpkgs.nixlore.dev>
References: <17267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17267#issuecomment-244621343
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anderspapitto I'd like to point out that their does seem to be a [patch for password store](https://lists.zx2c4.com/pipermail/password-store/2016-September/002382.html), but I do not know if it will be merged upstream.

I agree that coreutils shouldn't be the single binary, just because it saves ~5MB.

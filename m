From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmonad-with-packagages needlessly conflicts with ghc
Date: Sat, 04 May 2019 14:31:23 +0000
Message-ID: <60914.c489332113@nixpkgs.nixlore.dev>
In-Reply-To: <60914@nixpkgs.nixlore.dev>
References: <60914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60914#issuecomment-489332113
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg Does `makeWrapper` and `install` automatically create the neccessary directories if they do not exist? If so, the patch looks good to me.

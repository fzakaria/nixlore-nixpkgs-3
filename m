From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: antimony fails to build
Date: Thu, 05 Jul 2018 14:10:20 +0000
Message-ID: <42811.c402734914@nixpkgs.nixlore.dev>
In-Reply-To: <42811@nixpkgs.nixlore.dev>
References: <42811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42811#issuecomment-402734914
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected this back to https://github.com/NixOS/nixpkgs/commit/75e78eda1fd85ac7306acfe597eb5f55b7f60a55

@ttuegel can you speak as to how we can fix this?

While bisecting, I've noticed that even before this build failure started happening, startup stopped working with not finding `xcb` ... bisecting that one, now.

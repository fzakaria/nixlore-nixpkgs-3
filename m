From: "joncojonathan" <joncojonathan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keybase GUI shouldn't check hardcoded /keybase mountpoint
Date: Mon, 07 May 2018 08:16:53 +0000
Message-ID: <31261.c386993216@nixpkgs.nixlore.dev>
In-Reply-To: <31261@nixpkgs.nixlore.dev>
References: <31261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31261#issuecomment-386993216
X-GitHub-Login: joncojonathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @brainrape ,
While this does look like it'll work in most scenarios it doesn't solve the overall problem in #31261 as it's now just looking at two options of hardcoded mountpoint.  A better solution would be to have the wrapper (I may have used the wrong word, if so, sorry) check for where keybase is mounted and then use that.

Are we not able to do that instead?

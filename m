From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: provide a default vimrc
Date: Fri, 26 Feb 2016 22:07:12 +0000
Message-ID: <13486.c189503693@nixpkgs.nixlore.dev>
In-Reply-To: <13486@nixpkgs.nixlore.dev>
References: <13486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13486#issuecomment-189503693
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done ! The default vimrc is now fetched directly from arch.

@jagajaga I agree that we shouldn't change defaults. In general we want to maintain a minimal set of changes and try to push to upstream instead. The reason I am proposing this change here is because upstream is not going to adopt these changes and that most distros have caved and also provide their own default vimrc. If we don't do this we provide a strictly worse default experience than other distros. Especially when installing NixOS, the user hadn't had the chance to setup his environment but still needs an editor. I hope that it's alright with you that we make an exception this time.

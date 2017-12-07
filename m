From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "firefox-esr: 52.5.0esr -> 52.5.1esr"
Date: Thu, 07 Dec 2017 21:55:30 +0000
Message-ID: <32418.c350106344@nixpkgs.nixlore.dev>
In-Reply-To: <32418@nixpkgs.nixlore.dev>
References: <32418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32418#issuecomment-350106344
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 52.5.2esr was recently tagged, maybe we should upgrade instead

1) This is not a rebuild, since the old version should be in the build
   cache.

2) TBH, I hate that we have a single version of firefox and firefox-esr.
   Firefox derivation tends to break every second update. Can't we merge
   this, and then "add" not "replace" with a new one?

I would merge this.

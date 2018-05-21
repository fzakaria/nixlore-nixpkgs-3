From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon: strip /nixpkgs from nixpkgs channel
Date: Mon, 21 May 2018 22:40:41 +0000
Message-ID: <40016.c390804407@nixpkgs.nixlore.dev>
In-Reply-To: <40016@nixpkgs.nixlore.dev>
References: <40016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40016#issuecomment-390804407
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with that analysis, this change seems safe. I'm guessing it used to be needed for pre-15.09 channels but those seem to be garbage-collected already so I can't check.

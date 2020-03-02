From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.switcher: init at 26
Date: Mon, 02 Mar 2020 13:25:55 +0000
Message-ID: <81522.r367194693@nixpkgs.nixlore.dev>
In-Reply-To: <81522@nixpkgs.nixlore.dev>
References: <81522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81522#pullrequestreview-367194693
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for packaging this; I can remove the inlined expression from my configuration ^^

My derivation tracked an `unstable-YYYY-MM-DD` git version, but it looks like releases are frequent enough that that shouldn't be necessary.

@GrahamcOfBorg build gnomeExtensions.switcher

Reviewed-by: emilazy <emilazy@users.noreply.github.com>

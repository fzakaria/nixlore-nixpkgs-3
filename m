From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Traefik: 1.7.14 -> 2.2.0
Date: Mon, 02 Mar 2020 18:56:01 +0000
Message-ID: <76723.c593560390@nixpkgs.nixlore.dev>
In-Reply-To: <76723@nixpkgs.nixlore.dev>
References: <76723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76723#issuecomment-593560390
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @rnhmjoj for the review! I have made the following changes:

* Rebased to current master.
* Updated traefik to v2.1.6.
* Switched to `makeFlagsArray` as suggested by @rnhmjoj (sorry, rebasing took away @kalbasit's and @rnhmjoj's comments).

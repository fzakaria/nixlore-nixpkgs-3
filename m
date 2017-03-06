From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailpile: 0.4.1 -> 0.5.2
Date: Mon, 06 Mar 2017 22:58:40 +0000
Message-ID: <23058.c284562471@nixpkgs.nixlore.dev>
In-Reply-To: <23058@nixpkgs.nixlore.dev>
References: <23058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23058#issuecomment-284562471
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've marked it as broken in our stable distribution: 8605d317d1 as we can't remove it from that.

I marked it as insecure on next-stable (17.03, 85b47bbd5e) and unstable (6111f6a756) just in case the removal doesn't happen. Removing it is a bit tricky due to the service, but would happily merge a PR doing that.

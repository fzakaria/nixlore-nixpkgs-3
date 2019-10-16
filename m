From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.5.3 -> 2.6.0
Date: Wed, 16 Oct 2019 18:00:08 +0000
Message-ID: <69743.c542821132@nixpkgs.nixlore.dev>
In-Reply-To: <69743@nixpkgs.nixlore.dev>
References: <69743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69743#issuecomment-542821132
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I lost my own instance during a nixpkgs update

May I ask what exactly went wrong? Although Nextcloud has its quirks, the NixOS module seems rather stable to me :)

> I've registered to qcloud which worked yesterday but today, it shows "user disabled" when I try to login (in a browser). 

yeah, they actually changed the login flow to do browser logins (so you don't have to enter your credentials every time if the login is remembered by the browser). But, as I've found several results to `qcloud`, would you mind telling me which one you mean?

Also, is this compatible to nextcloud (and is the error therefore relevant?).

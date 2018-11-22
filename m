From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 2.3.3 -> 2.5.0
Date: Thu, 22 Nov 2018 20:57:03 +0000
Message-ID: <50463.c441119001@nixpkgs.nixlore.dev>
In-Reply-To: <50463@nixpkgs.nixlore.dev>
References: <50463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50463#issuecomment-441119001
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't able to test the gnome-keyring version properly because in my current setup it is nonfunctional.

I did and it seems to work.

(I simply did `services.gnome3.gnome-keyring.enable = true;`)

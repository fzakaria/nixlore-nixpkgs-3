From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eolie: init at 0.9.14
Date: Tue, 26 Dec 2017 03:58:21 +0000
Message-ID: <32092.c353913836@nixpkgs.nixlore.dev>
In-Reply-To: <32092@nixpkgs.nixlore.dev>
References: <32092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32092#issuecomment-353913836
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Mic92  for the review; sorry for taking so long to get back.

I've force pushed a fix that:

* Updates to 0.9.16 (latest upstream)
* Change source location to gitlab.gnome.org (new location upstream)
* Add libsecret dep
* Add patch to fix webextension crashing (can remove once upstream; https://gitlab.gnome.org/gnumdk/eolie/merge_requests/262)

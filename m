From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eolie: init at 0.9.14
Date: Fri, 01 Dec 2017 23:15:22 +0000
Message-ID: <32092.c348639407@nixpkgs.nixlore.dev>
In-Reply-To: <32092@nixpkgs.nixlore.dev>
References: <32092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32092#issuecomment-348639407
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @Mic92 - I forced pushed a fix that:

* Moves build tools to `nativeBuildInputs`
* Updates to 0.9.14 (the latest upstream release)

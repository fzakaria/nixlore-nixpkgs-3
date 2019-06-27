From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Thu, 27 Jun 2019 21:56:02 +0000
Message-ID: <55413.c506526047@nixpkgs.nixlore.dev>
In-Reply-To: <55413@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#issuecomment-506526047
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to pitch in and say that I am happy that @Infinisil did not accept the PR as it was initially, because although I am not sure yet whether this is the best approach, it would have been painful to keep the module in sync with the updates, while in its current form the module is unlikely to need any changes. Maybe only after major releases, but the changelog is easy to check and so automatic updates can be passed without much trouble.

I had some troubles with the default ACME SSL certificates module, so I made one for dehydrated (not yet made PR for it, still testing it) in a similar style as I ended making the one for bitwarden_rs, since they both are configured in a similar style (file with environment variables).

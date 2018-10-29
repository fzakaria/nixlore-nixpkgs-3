From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email module: init
Date: Mon, 29 Oct 2018 15:45:34 +0000
Message-ID: <49228.c433961810@nixpkgs.nixlore.dev>
In-Reply-To: <49228@nixpkgs.nixlore.dev>
References: <49228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49228#issuecomment-433961810
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh hold. Apparently the test passes but on my server it fails due to `KeyError: 'getpwuid(): uid not found: 65140'`, so I guess actually `DynamicUser` isn't going to be a possibility… reverting this change and pushing again.

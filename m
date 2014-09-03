From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: Set cabundle in configure. Closes #3382
Date: Wed, 03 Sep 2014 07:14:01 +0000
Message-ID: <3384.c54260116@nixpkgs.nixlore.dev>
In-Reply-To: <3384@nixpkgs.nixlore.dev>
References: <3384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3384#issuecomment-54260116
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that curl with a fixed certificate bundle is not nice to Nix users on non-NixOS distributions who expected their /etc/ca-bundle.crt to get honoured.

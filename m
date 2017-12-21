From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ELK: 5.6.1 -> 5.6.5 & add ELK 6.1.0
Date: Thu, 21 Dec 2017 19:57:49 +0000
Message-ID: <32822.c353443831@nixpkgs.nixlore.dev>
In-Reply-To: <32822@nixpkgs.nixlore.dev>
References: <32822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32822#issuecomment-353443831
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something funny is going on with using `"5"` and `"6"` as the names in the attribute set your're mapping over. `"elk5"` and `elk6` works.

From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME stopped working in 16.09
Date: Thu, 15 Dec 2016 11:42:17 +0000
Message-ID: <21144.c267308128@nixpkgs.nixlore.dev>
In-Reply-To: <21144@nixpkgs.nixlore.dev>
References: <21144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21144#issuecomment-267308128
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I tried to packageOverride the changes in #21102 but the issue still persists unfortunately (in a clean box, where `/var/lib/acme/acme-challenge` does _not_ exist yet

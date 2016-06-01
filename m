From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport nvidia-x11: 361.42 -> 361.45.11 to 16.03
Date: Wed, 01 Jun 2016 11:28:03 +0000
Message-ID: <15885.c222965442@nixpkgs.nixlore.dev>
In-Reply-To: <15885@nixpkgs.nixlore.dev>
References: <15885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15885#issuecomment-222965442
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VirtualBox was also broken due to the upgrade of `latest` (https://github.com/NixOS/nixpkgs/issues/15877).

Would it make sense to keep `latest` point to 4.5 so as not to break stable?

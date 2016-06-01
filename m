From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport nvidia-x11: 361.42 -> 361.45.11 to 16.03
Date: Wed, 01 Jun 2016 12:36:36 +0000
Message-ID: <15885.c222979134@nixpkgs.nixlore.dev>
In-Reply-To: <15885@nixpkgs.nixlore.dev>
References: <15885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15885#issuecomment-222979134
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `latest` being 4.5 is pretty arbitrary, our default is 4.4. I picked latest knowing it'd be broken from time to time. Beyond that, perhaps pinning latest to 4.5 is the thing to do for 16.03

From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squishyball: init at 19580
Date: Tue, 06 Sep 2016 10:55:45 +0000
Message-ID: <18354.c244916601@nixpkgs.nixlore.dev>
In-Reply-To: <18354@nixpkgs.nixlore.dev>
References: <18354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18354#issuecomment-244916601
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t really get the Travis output, but `platforms` should probably be set to `linux` only (as e.g. `libopus` is Linux-only). Will do that.

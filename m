From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notmuch: build broken with gnupg 2.2.6 (18.03)
Date: Thu, 19 Apr 2018 10:08:11 +0000
Message-ID: <39124.c382681975@nixpkgs.nixlore.dev>
In-Reply-To: <39124@nixpkgs.nixlore.dev>
References: <39124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39124#issuecomment-382681975
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building notmuch with GMime 2 will fix this for now, bumping GMime to `3.2.0` does not.

I'll prepare a PR, and will further investigate.

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysql: drop support for deprecated package & module option
Date: Tue, 25 Jun 2019 22:28:44 +0000
Message-ID: <63786.c505646473@nixpkgs.nixlore.dev>
In-Reply-To: <63786@nixpkgs.nixlore.dev>
References: <63786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63786#issuecomment-505646473
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin We shouldn't keep around EOL MySQL versions in nixpkgs.

You should try to get that application working with more recent MySQL versions, and if that's absolutely not possible, you can pin an older version of nixpkgs for your specific usecase.

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: bring back php with curl and json
Date: Tue, 07 Apr 2020 22:44:50 +0000
Message-ID: <84674.c610656568@nixpkgs.nixlore.dev>
In-Reply-To: <84674@nixpkgs.nixlore.dev>
References: <84674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84674#issuecomment-610656568
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, `php` should already be a `php` containing the default packages, but `patchShebangs` picks the wrong php for some reason.

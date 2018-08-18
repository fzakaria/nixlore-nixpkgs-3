From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.8 -> 7.2.9
Date: Sat, 18 Aug 2018 09:30:54 +0000
Message-ID: <45159.c414045097@nixpkgs.nixlore.dev>
In-Reply-To: <45159@nixpkgs.nixlore.dev>
References: <45159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45159#issuecomment-414045097
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog here: https://secure.php.net/ChangeLog-7.php#7.2.9

Looks like there's some memory leaks and a segfault fixed, and I'd say that's reason enough to backport it to stable.

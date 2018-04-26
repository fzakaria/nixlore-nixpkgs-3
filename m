From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.4 -> 7.2.5
Date: Thu, 26 Apr 2018 10:24:38 +0000
Message-ID: <39528.c384590382@nixpkgs.nixlore.dev>
In-Reply-To: <39528@nixpkgs.nixlore.dev>
References: <39528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39528#issuecomment-384590382
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now there's a ChangeLog for this released. It wasn't out yet when this PR was made.

https://secure.php.net/ChangeLog-7.php#7.2.5

We do need to backport this to 18.03 (not earlier releases since 7.2 wasn't in there) due to security related updates.

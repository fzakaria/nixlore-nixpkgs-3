From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] php: Fix php pcre by using external lib
Date: Sun, 12 Nov 2017 09:24:03 +0000
Message-ID: <31526.c343723933@nixpkgs.nixlore.dev>
In-Reply-To: <31526@nixpkgs.nixlore.dev>
References: <31526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31526#issuecomment-343723933
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should block the big channels and not the small ones.  Given that we do have `php` in the small ones as well, I suggest to make them depend on this check as well (better confirmed by someone else as well).

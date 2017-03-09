From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update python.md
Date: Thu, 09 Mar 2017 18:01:03 +0000
Message-ID: <23669.c285429897@nixpkgs.nixlore.dev>
In-Reply-To: <23669@nixpkgs.nixlore.dev>
References: <23669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23669#issuecomment-285429897
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple more comments:
- There is a whole section on overriding just below this piece. It would be better to either include it there, or, at the very least, put it below it instead of above it.
- `bepasty-server` is an unfortunate example. That package shouldn't be in `pythonPackages` because its not a Python library.
- You're using `super` for both 'layers'. Maybe its better to use a different name for each layer.

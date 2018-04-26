From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: implement most of #33599
Date: Thu, 26 Apr 2018 14:05:56 +0000
Message-ID: <39464.c384653372@nixpkgs.nixlore.dev>
In-Reply-To: <39464@nixpkgs.nixlore.dev>
References: <39464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39464#issuecomment-384653372
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All nitpicks fixed.

@7c6f434c @Ekleog the python change didn't really matter because builder-specific python builders (like for `setup.py`, `wheel`, etc) explicitly set `doCheck` and most packages use those, but I agree that it looks violent. Let's change it later.

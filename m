From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django: 1.11.24 -> 1.11.26
Date: Wed, 04 Dec 2019 22:36:04 +0000
Message-ID: <74902.c561871369@nixpkgs.nixlore.dev>
In-Reply-To: <74902@nixpkgs.nixlore.dev>
References: <74902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74902#issuecomment-561871369
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be done soon.

django-1.11 is the last LTR branch supporting python2, and it reach EOL by april 2020. So before release-20.03, I plan to turn django-2.2 the main django branch supported in nixpkgs, turning off python2 support in the same time.

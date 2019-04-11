From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible_2_6: 2.6.9 -> 2.6.15
Date: Thu, 11 Apr 2019 21:12:36 +0000
Message-ID: <58286.r225796330@nixpkgs.nixlore.dev>
In-Reply-To: <58286@nixpkgs.nixlore.dev>
References: <58286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58286#pullrequestreview-225796330
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I was a bit too quick: Why the `pythonPackages` prefix? Seems like `ansible_2_6` isn't a python library which would be in the `pythonPackages` package set.

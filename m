From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set TZ environment variable?
Date: Wed, 22 Feb 2017 12:41:16 +0000
Message-ID: <23053.c281658402@nixpkgs.nixlore.dev>
In-Reply-To: <23053@nixpkgs.nixlore.dev>
References: <23053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23053#issuecomment-281658402
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* I would only consider changing this if somebody shows a *real-world* performance impact, i.e. not a program that loops calling `localtime()`.

* Even then it would be more productive to fix this in Glibc.

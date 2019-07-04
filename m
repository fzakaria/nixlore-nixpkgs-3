From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matplotlib: 3.0.3 -> 3.1.1
Date: Thu, 04 Jul 2019 08:10:59 +0000
Message-ID: <64251.c508385767@nixpkgs.nixlore.dev>
In-Reply-To: <64251@nixpkgs.nixlore.dev>
References: <64251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64251#issuecomment-508385767
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  - No longer requires a framework build of Python to use OSX backend

Great! OSX backend is the default on Darwin, and since we don't have a framework build of Python in `nixpkgs`, older versions of `matplotlib` didn't work properly on that platform.

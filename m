From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.entrypoints: fix python2 build
Date: Tue, 30 Oct 2018 13:56:23 +0000
Message-ID: <49458.c434310541@nixpkgs.nixlore.dev>
In-Reply-To: <49458@nixpkgs.nixlore.dev>
References: <49458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49458#issuecomment-434310541
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I originally noticed the regression on python-unstable because I based #49446 on python-unstable because it relies on the cython upgrade. By the time it is unblocked (when mesa is upgraded) that'll probably be in master though.

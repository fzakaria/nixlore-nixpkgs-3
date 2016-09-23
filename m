From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop JDK 1.6 and 1.7
Date: Fri, 23 Sep 2016 14:58:24 +0000
Message-ID: <18878.c249215645@nixpkgs.nixlore.dev>
In-Reply-To: <18878@nixpkgs.nixlore.dev>
References: <18878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18878#issuecomment-249215645
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, maybe better would be to add flag `meta.upstreamMaintained = false` to indicate, that nobody is interested in adding fixes to this version. It is still inconvenient to pin nixpkgs to get needed package.

From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please update uriparser to 0.9.0, includes security fixes
Date: Thu, 01 Nov 2018 12:36:30 +0000
Message-ID: <49274.c435027434@nixpkgs.nixlore.dev>
In-Reply-To: <49274@nixpkgs.nixlore.dev>
References: <49274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49274#issuecomment-435027434
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hartwork i opened a PR for backporting it to our fresh and stable release. This update pointed also to a build insufficiency in googletest - lacked provided support for pkgconfig - which will benefit other developers, too.

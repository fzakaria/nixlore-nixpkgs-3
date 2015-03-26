From: "kevinmarsh" <kevinmarsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pyScss python package
Date: Thu, 26 Mar 2015 14:56:11 +0000
Message-ID: <6993.c86551154@nixpkgs.nixlore.dev>
In-Reply-To: <6993@nixpkgs.nixlore.dev>
References: <6993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6993#issuecomment-86551154
X-GitHub-Login: kevinmarsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok the [second build passed](https://travis-ci.org/NixOS/nixpkgs/builds/55958443) so looks like updating `enum34` was the culprit, I'll investigate further and PR that seperately

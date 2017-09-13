From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odbc: begin generalizing over different driver managers
Date: Wed, 13 Sep 2017 17:51:51 +0000
Message-ID: <20960.r12070508@nixpkgs.nixlore.dev>
In-Reply-To: <20960@nixpkgs.nixlore.dev>
References: <20960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20960#pullrequestreview-12070508
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think that this could also be done without nixOS-modules?

It’s been a while so I don’t remember the whole setup in this PR, but e.g. in [the last argument of the MS ODBC package](https://github.com/NixOS/nixpkgs/pull/20960/files#diff-228143944a0d290d4c035df721aec06b) you can see there is a way to override the driver on a package level (aka. a level that doesn’t need modules).

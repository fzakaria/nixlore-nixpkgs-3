From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redwax-modules: 0.2.1 -> 0.2.2/0.2.3
Date: Sun, 16 Feb 2020 21:52:15 +0000
Message-ID: <80182.c586758383@nixpkgs.nixlore.dev>
In-Reply-To: <80182@nixpkgs.nixlore.dev>
References: <80182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80182#issuecomment-586758383
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dirkx nice cleanup, looking good :+1:

Please squash commits and set the commit message to something like `redwax-modules: 0.2.1 -> 0.2.2/0.2.3`. Ideally this PR would be a commit per package update with each commit having a message following the [CONTRIBUTING.MD](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) guidelines, such as `apacheHttpdPackages.mod_ca: 0.2.1 -> 0.2.2`. Something to keep in mind for future updates.

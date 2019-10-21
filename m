From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sphinxcontrib-devhelp: init at 1.0.1
Date: Mon, 21 Oct 2019 23:44:45 +0000
Message-ID: <71593.c544753493@nixpkgs.nixlore.dev>
In-Reply-To: <71593@nixpkgs.nixlore.dev>
References: <71593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71593#issuecomment-544753493
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you could technically do an override and pass whether or not you want the dependencies to test themselves, but AFAIK this is discouraged as you get a lot of one-off derivations

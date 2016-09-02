From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update google-chrome versions
Date: Fri, 02 Sep 2016 18:39:40 +0000
Message-ID: <17500.c244455695@nixpkgs.nixlore.dev>
In-Reply-To: <17500@nixpkgs.nixlore.dev>
References: <17500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17500#issuecomment-244455695
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Worth noting: It looks like google-chrome-beta and google-chrome-dev derivations are still broken, because the override to change the channel name isn't having the right effect.

Indeed. See also https://github.com/NixOS/nixpkgs/issues/18225

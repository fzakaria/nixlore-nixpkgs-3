From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add developer accessible backdoor to VM tests infrastructure.
Date: Fri, 28 Sep 2018 09:53:00 +0000
Message-ID: <47418.c425385099@nixpkgs.nixlore.dev>
In-Reply-To: <47418@nixpkgs.nixlore.dev>
References: <47418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47418#issuecomment-425385099
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm merging this by discarding my concern about backdoor being a security issue given that `shell` is also placed into the temp directory - which is then used by testing infrastructure.

I know this is far from perfect, but I've managed to debug my test failures easily - so it does the job. Any improvements are welcome to be done on top of this work.

Going to backport to 18.09 as well.

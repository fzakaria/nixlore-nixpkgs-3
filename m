From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add git sync
Date: Wed, 13 Jun 2018 03:53:35 +0000
Message-ID: <41876.c396805423@nixpkgs.nixlore.dev>
In-Reply-To: <41876@nixpkgs.nixlore.dev>
References: <41876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41876#issuecomment-396805423
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm I think that in this case, sinceall building involves copying a file, the more important test is at runtime.

I tried running the resulting wrapped binary with `PATH=""` and things seemed to work.
Is there are more nixosy way to do this?

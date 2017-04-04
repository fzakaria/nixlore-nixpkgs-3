From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmtp: fix the `Using the 'memory' GSettings backend` issue.
Date: Tue, 04 Apr 2017 10:03:38 +0000
Message-ID: <24602.c291454230@nixpkgs.nixlore.dev>
In-Reply-To: <24602@nixpkgs.nixlore.dev>
References: <24602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24602#issuecomment-291454230
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See how wrapGAppsHook is defined (I think in all-packages.nix), it should have this package propagated so it finds it later. I would have given a link but I'm from the phone. 
-- 
Nikolay.

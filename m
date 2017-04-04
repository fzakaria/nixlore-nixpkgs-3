From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmtp: fix the `Using the 'memory' GSettings backend` issue.
Date: Tue, 04 Apr 2017 09:18:07 +0000
Message-ID: <24602.c291442316@nixpkgs.nixlore.dev>
In-Reply-To: <24602@nixpkgs.nixlore.dev>
References: <24602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24602#issuecomment-291442316
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I read the code of wrap-gapps-hook.sh it still requires `dconf` as a buildInput when wrapGAppsHook is used.

Yes, the warning goes away, when adding `dconf` to `buildInputs` to the baobab package.

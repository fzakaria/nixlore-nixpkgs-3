From: "KirilMihaylov" <KirilMihaylov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Mon, 25 May 2026 01:18:42 +0000
Message-ID: <475318.c4530829215@nixpkgs.nixlore.dev>
In-Reply-To: <475318@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#issuecomment-4530829215
X-GitHub-Login: KirilMihaylov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260525011842.6M2DksLBLJTMU7iLRm4c-k3qcDIdGwC9lTYCee7yEgU@z>

Just for future reference, removing the `.mozconfig` isn't a good idea, because that's where they disable telemetry and some other things which distinguish it from the stock version. Patching would be a better idea.

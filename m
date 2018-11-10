From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Remove jdk dependency on aarch32/64
Date: Sat, 10 Nov 2018 15:28:57 +0000
Message-ID: <50179.c437591701@nixpkgs.nixlore.dev>
In-Reply-To: <50179@nixpkgs.nixlore.dev>
References: <50179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50179#issuecomment-437591701
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appear to have messed something up. This shouldn't trigger any rebuilds on other platforms.

It's probably the configureFlags which has changed.

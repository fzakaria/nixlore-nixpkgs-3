From: "init0-lux" <init0-lux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] notion-app: (linux) init at 7.49.0
Date: Wed, 23 Dec 2026 20:39:49 +0000
Message-ID: <606056.c8008044321@nixpkgs.nixlore.dev>
In-Reply-To: <606056@nixpkgs.nixlore.dev>
References: <606056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606056#issuecomment-8008044321
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the [latest commit](https://github.com/NixOS/nixpkgs/commit/da8b7338a324c14bb853ba5efe5e413971619a28) on NixOS 25.11, KDE Plasma 6.5.6, with X11. used Firefox 151.0.1 with a fresh profile and a temporary desktop handler registration. 
Before I tested auth, I also tried a "notion://test" which worked as expected.
Both the test link and authenticated login worked.

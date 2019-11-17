From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vym: 2.6.11. -> 2.7.0 and fix qt5
Date: Sun, 17 Nov 2019 10:10:51 +0000
Message-ID: <73543.c554731059@nixpkgs.nixlore.dev>
In-Reply-To: <73543@nixpkgs.nixlore.dev>
References: <73543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73543#issuecomment-554731059
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mentioned pull Request does not incorporate the `wrapQtAppsHook`, so the executable probably won't run properly. Also I would like to mention, that version 2.7.1 is a development snapshot of vym.

From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: Fix broken glfw fork issue
Date: Sat, 19 Oct 2019 03:55:38 +0000
Message-ID: <71233.c544083141@nixpkgs.nixlore.dev>
In-Reply-To: <71233@nixpkgs.nixlore.dev>
References: <71233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71233#issuecomment-544083141
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the PR. The derivation now pulls the dependencies with `fetchFromGitHub`, not as submodules.

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove Xfce 4.12
Date: Sat, 14 Sep 2019 17:52:00 +0000
Message-ID: <68737.c531499955@nixpkgs.nixlore.dev>
In-Reply-To: <68737@nixpkgs.nixlore.dev>
References: <68737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68737#issuecomment-531499955
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand a situation where there would be different versions of Xfce on the stable release and unstable, but I don't think we should maintain multiple package sets. It makes the release more difficult.
People could expect the same quality by distributing the latest stable release and its predecessor.
Suddenly we're maintaining two different interfaces to interact with the same software, just at different points in time. There may be issues with the latest release, but it is a __stable__ release so they hopefully won't be blocking issues (xfce appears to have more maturity to avoid this.)

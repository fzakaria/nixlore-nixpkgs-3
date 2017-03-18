From: "neeasade" <neeasade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meh: init at 0.3
Date: Sat, 18 Mar 2017 23:32:16 +0000
Message-ID: <24027.c287582765@nixpkgs.nixlore.dev>
In-Reply-To: <24027@nixpkgs.nixlore.dev>
References: <24027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24027#issuecomment-287582765
X-GitHub-Login: neeasade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm thanks for reviewing -- I was taking a look at this and actually realized that 0.3 is from 2010 while the latest rev has had 25 commits since then -- I would add a default @ v0.3 and an unstable.nix except v0.3 doesn't compile (appears change in giflib function since that time) -- advice? maybe keep as fetchFromGitHub and use rev as version, default.nix following latest instead of release?

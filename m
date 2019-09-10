From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature request] Nightly tagging
Date: Tue, 10 Sep 2019 20:36:40 +0000
Message-ID: <68437.c530108833@nixpkgs.nixlore.dev>
In-Reply-To: <68437@nixpkgs.nixlore.dev>
References: <68437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68437#issuecomment-530108833
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also fail to see the value of what you're proposing, especially as you describe a motivating issue but also do not expect any stability guarantees. At that point you can just take an arbitrary commit.

Now, you will probably want to have binary substitutes. In that case, all channel updates are recorded. E.g., see https://channels.nix.gsc.io/nixpkgs-unstable/history

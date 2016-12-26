From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.4.0
Date: Mon, 26 Dec 2016 16:54:38 +0000
Message-ID: <21419.c269226588@nixpkgs.nixlore.dev>
In-Reply-To: <21419@nixpkgs.nixlore.dev>
References: <21419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21419#issuecomment-269226588
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@manveru Bezel was broken before, I think. This should not be a blocker for a ruby update. I currently work on a replacement of buildFHSUserEnv, which allows to skip `/sys`.

From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages broken in master
Date: Thu, 03 Aug 2017 13:11:05 +0000
Message-ID: <27873.c319964438@nixpkgs.nixlore.dev>
In-Reply-To: <27873@nixpkgs.nixlore.dev>
References: <27873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27873#issuecomment-319964438
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas the bisecting script that I started last night---after trying a straight revert of ea7d13c didn't apply cleanly, I figured I'd just let git do the work---was faulty; I've fixed it, but there's a lot of rebuilding going on, so it's slow; so if you have specific ideas for how to attack the problem, please go ahead, otherwise hopefully the bisect will have finished by this evening.

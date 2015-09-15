From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-packages multiprocessing: remove package
Date: Tue, 15 Sep 2015 12:45:03 +0000
Message-ID: <9873.c140375983@nixpkgs.nixlore.dev>
In-Reply-To: <9873@nixpkgs.nixlore.dev>
References: <9873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9873#issuecomment-140375983
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh My pull request solves a timing problem that makes the test fail on slow machines.
I never saw any problem on hydra regarding the multiprocessing package.

Can you show me how you detected a problem with it ?
I am not yet comfortable with hydra.

If you do not mind, I will update my pull request to include the fix for the multiprocessing package.

From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Mon, 10 Sep 2018 22:20:40 +0000
Message-ID: <38698.c420080632@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-420080632
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat `nox-review` mentions that this PR rebuilds over 1200 packages so I guess this first has to go through the staging branch. I'm unfamiliar with that procedure so I would appreciate some guidance and I see that you merge into staging a lot. So how does it work?

* Do I just merge this PR into `staging` and will it then automatically merge into `master` when everything has build successfully?

* Or does the latter need to happen manually?

* What's the difference between `staging` and `staging-next`?

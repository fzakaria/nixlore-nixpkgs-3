From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.16.5 -> 3.17.0
Date: Tue, 31 Mar 2020 10:31:22 +0000
Message-ID: <83862.c606539792@nixpkgs.nixlore.dev>
In-Reply-To: <83862@nixpkgs.nixlore.dev>
References: <83862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83862#issuecomment-606539792
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do we go about testing this one?

Please rebase the pull request onto the `staging` branch. We will test some canary packages by hand, and let Hydra test the rest after merging. The `staging` branch won't be merged into `master` until any significant problems are fixed.

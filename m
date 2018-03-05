From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] sqlite: Raising max variable number and max expr depth values
Date: Mon, 05 Mar 2018 07:26:36 +0000
Message-ID: <36293.c370331556@nixpkgs.nixlore.dev>
In-Reply-To: <36293@nixpkgs.nixlore.dev>
References: <36293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36293#issuecomment-370331556
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjau We have a branch called `staging` that is used for mass rebuilds before pushing them to master. Hydra has a jobset for staging. When we merge staging into master all packages are already built. You just need to rebase your commit onto staging and change the target branch of this PR (below the title).

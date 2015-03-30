From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make cmake install shared libraries with full install names by default
Date: Mon, 30 Mar 2015 18:09:46 +0000
Message-ID: <6947.c87776864@nixpkgs.nixlore.dev>
In-Reply-To: <6947@nixpkgs.nixlore.dev>
References: <6947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6947#issuecomment-87776864
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, it seems you can't change the target branch of an existing PR (http://stackoverflow.com/questions/24159036/how-to-modify-a-pull-request-on-github-to-change-target-branch-to-merge-into).

The cleanest solution would be to cherry-pick your change onto a new `cmake-full-install-name` (or whatever) branch created from staging instead of master, close this PR, and open a new PR with the staging branch as the target.

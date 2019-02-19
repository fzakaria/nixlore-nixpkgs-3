From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Tue, 19 Feb 2019 19:35:04 +0000
Message-ID: <45670.r205410586@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#pullrequestreview-205410586
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@calbrecht and me just reviewed the new changes for flannel and etcd and inspected the cluster state in the NixOS tests. We think this should be merged ASAP because it makes the k8s NixOS module usable for quick test deploys of a k8s cluster. We will open new PRs for @calbrecht changes after this PR is merged.

As we're approaching the 19.03 feature freeze, I would like to merge this in the current state in 24 hours if nobody disagrees. From the feedback here and Discourse it looks like quite a few people are already running or have tested this PR.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>

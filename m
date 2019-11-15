From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.9.5 -> 1.9.6
Date: Fri, 15 Nov 2019 07:21:49 +0000
Message-ID: <73415.c554245071@nixpkgs.nixlore.dev>
In-Reply-To: <73415@nixpkgs.nixlore.dev>
References: <73415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73415#issuecomment-554245071
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg test gitea

I'm thinking that maybe we want 1.9.5 -> 1.9.6 and 1.9.6 -> 1.10.0? We need to decide if we want to backport 1.10.0 to stable or if we want to stick it to the 1.9.X series. If we have the latter we should probably get 1.9.6 in master to be able to cherry-pick that commit.

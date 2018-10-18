From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.8 -> 8.0.0
Date: Thu, 18 Oct 2018 10:13:21 +0000
Message-ID: <48560.c430953979@nixpkgs.nixlore.dev>
In-Reply-To: <48560@nixpkgs.nixlore.dev>
References: <48560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48560#issuecomment-430953979
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra building `staging` seems a relatively less important thing in the workflow.  It's mainly a target branch for changes; real stabilization is supposed to happen in `staging-next`, without intrusion from other non-stabilizing changes.  That's what the RFC is about.  Some small pre-testing jobset is also discussed in the RFC, but we don't have it now.  I can imagine even a full darwin-less jobset, as the two Linux platforms are relatively strong on Hydra ATM.

From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.8 -> 8.0.0
Date: Tue, 16 Oct 2018 22:11:49 +0000
Message-ID: <48560.c430419344@nixpkgs.nixlore.dev>
In-Reply-To: <48560@nixpkgs.nixlore.dev>
References: <48560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48560#issuecomment-430419344
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this should go to `staging`.

> But staging looks disabled since 2018-09-25 

@volth I believe that was a temporary change to avoid frequently restarting mass rebuilds on `staging` now that we have `staging-next` to stabilize the builds. Mass rebuilds should go to `staging` anyway, which is merged to `staging-next` regularly.

However, I think `staging` should be switched back to a regular Hydra evaluation schedule soon as suggested in https://github.com/NixOS/rfcs/pull/26 . @vcunat what is the plan here?

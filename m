From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint: 1.0 -> 1.90
Date: Mon, 16 Dec 2019 11:48:47 +0000
Message-ID: <74656.c566028625@nixpkgs.nixlore.dev>
In-Reply-To: <74656@nixpkgs.nixlore.dev>
References: <74656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74656#issuecomment-566028625
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I have just tested locally, and it broke fprintd : I thought I checked it correctly, but it seems I missed this. I was working directly with the library itself most of the time recently so I didn't noticed it. I would like to apologize for that, I'll be more careful next time before proposing a PR.

I have a draft PR #75435 waiting for upstream to merge the update on fprintd : maybe we should revert this change, and I add both updates inside the other draft PR ?

Upstream states that :

> The current codebase is considered stable at this point. However, due to the lack of wider testing it is only released as a 1.90.0 release which can be considered a beta-release for 2.0.

I had understanding this as "It works now, but we will wait a bit before we release 2.0" (mostly for firmware upgrades from what I've read in the issues/MR on upstream).

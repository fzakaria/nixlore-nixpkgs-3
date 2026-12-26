From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Sat, 26 Dec 2026 15:42:58 +0000
Message-ID: <78640.c8096867842@nixpkgs.nixlore.dev>
In-Reply-To: <78640@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#issuecomment-8096867842
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing since this functionality is now covered by `types.externalPath`, based on the `pathWith` API.
The flag to allow secret paths inside the store is a nice idea, but I'd say the PR in its state doesn't make sense to be merged, so if there's demand, I'd propose to have someone file a new PR for this.

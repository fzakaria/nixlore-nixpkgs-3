From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: 4.9-rc5 -> 4.9-rc6
Date: Mon, 21 Nov 2016 09:53:44 +0000
Message-ID: <20591.c261892555@nixpkgs.nixlore.dev>
In-Reply-To: <20591@nixpkgs.nixlore.dev>
References: <20591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20591#issuecomment-261892555
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus I don't think we need to backport testing kernels to stable. These shouldn't be used for stable/production environments anyway. (Also noted in #20413)

Furthermore, I don't think we need PRs for these simple version bumps. They only clutter the list of PRs and are of no use because they won't get a review (as it's not needed) and you end up merging them yourself anyway. That's why you should just push them to master.

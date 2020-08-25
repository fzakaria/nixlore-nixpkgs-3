From: "maddovr" <maddovr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Tue, 25 Aug 2020 11:44:34 +0000
Message-ID: <84117.c679974540@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-679974540
X-GitHub-Login: maddovr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My €0.02 is that it should be doable now since the stable branch is in quite good state atm (save vulkan, but I don't see it getting fixed before the end of the year honestly), the real issue is that you truly want to update yuzu **at least** bi-weekly, if not weekly, since new features and important bugfixes get merged basically daily from the early access builds back to the main branch, and stuff like compatibility grows by *everyday*. The trend is stable for now, and I'd expect a slow-down some time next year. Merging it once and forgetting to update it is basically the same as not packaging it at all.

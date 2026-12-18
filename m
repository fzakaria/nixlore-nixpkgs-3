From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 3.4.3 -> 4.0.0
Date: Fri, 18 Dec 2026 11:37:17 +0000
Message-ID: <603364.c7839214720@nixpkgs.nixlore.dev>
In-Reply-To: <603364@nixpkgs.nixlore.dev>
References: <603364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603364#issuecomment-7839214720
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218113717.cXK8-1n9P56AM0oqTU52aA8rmo8TkEc_rX5KmZCCruo@z>

> Btw, do you know if there's a way not to take any settings from the DB?

Not without patching: https://github.com/immich-app/immich/blob/5442733f593aea9b5e826e476fc23ec2e21408da/server/src/utils/config.ts#L114-L118

We could ask upstream, but they might be against this. Given config/env take precedence over DB, I don't see this as a big issue.

Also, they've already tagged v4.0.0, so it should be out soon. I'll update the PR to that too.

From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skytemple: Make it compatible with pillow 13.0.0
Date: Tue, 15 Dec 2026 13:36:13 +0000
Message-ID: <590094.r6352129706@nixpkgs.nixlore.dev>
In-Reply-To: <590094@nixpkgs.nixlore.dev>
References: <590094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590094#pullrequestreview-6352129706
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215133613.LpUp_P_-PYSJ-RhGVg_ikrJlXiswYHG2v3GvUYKCazI@z>

your upstream PR https://github.com/SkyTemple/skytemple/pull/854 is failing their checks and is still in draft. I don't think this PR should be marked as ready until at least their CI passes. Further, once the code quality issues are addressed, you should include these patch files directly since they're from your fork.

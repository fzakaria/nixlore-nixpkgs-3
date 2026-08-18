From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2raya: 2.2.7.5 -> 2.5.18
Date: Tue, 18 Aug 2026 08:32:45 +0000
Message-ID: <553491.r4958999872@nixpkgs.nixlore.dev>
In-Reply-To: <553491@nixpkgs.nixlore.dev>
References: <553491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553491#pullrequestreview-4958999872
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260818083245.uTEO9nLYDMIZlPyQmu_Ifg7u5tntrHU0EkTuSLHn4C4@z>

Changes requested.

The new version of v2raya no longer uses v2ray core directly, but uses new `v2raya_core`, which adds some wrappers based on `xray`.
So simply bumping the version is not enough.

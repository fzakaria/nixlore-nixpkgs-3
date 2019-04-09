From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-19.03] containerd: 1.2.5 -> 1.2.6
Date: Tue, 09 Apr 2019 18:33:37 +0000
Message-ID: <59226.c481377031@nixpkgs.nixlore.dev>
In-Reply-To: <59226@nixpkgs.nixlore.dev>
References: <59226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59226#issuecomment-481377031
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. Changes in the release branches typically go via the `master` branch. Ensure the change is in `master`/`staging-next`/`staging` and then `cherry-pick -x` the change.

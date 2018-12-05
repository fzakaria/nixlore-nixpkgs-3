From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus/exporters: fix DynamicUser regression
Date: Wed, 05 Dec 2018 03:32:36 +0000
Message-ID: <51545.c444346420@nixpkgs.nixlore.dev>
In-Reply-To: <51545@nixpkgs.nixlore.dev>
References: <51545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51545#issuecomment-444346420
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that the regression was cherry-picked onto release-18.09 in 7277b1d90843b61bdc69f6b940501e7fa0612109. The fix probably should be applied there as well since it's a security/defense in depth regression and violates the behavior described by the module documentation.

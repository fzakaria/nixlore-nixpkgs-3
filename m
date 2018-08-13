From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Mon, 13 Aug 2018 23:37:45 +0000
Message-ID: <44994.c412701824@nixpkgs.nixlore.dev>
In-Reply-To: <44994@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#issuecomment-412701824
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the test seems to fail as it's missing the following commit: https://github.com/mayflower/nixpkgs/commit/dc1158a95058f5895156293b389ed4303a81a6cf

The commit doesn't apply automatically onto NixOS master due to minor changes in the Nginx module. I rebased it in my fork and filed a PR here: https://github.com/mayflower/nixpkgs/pull/68

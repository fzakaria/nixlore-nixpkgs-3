From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildkite service fails to start when secrets aren't globally readable
Date: Sat, 13 Jul 2019 07:02:33 +0000
Message-ID: <64670.c511096317@nixpkgs.nixlore.dev>
In-Reply-To: <64670@nixpkgs.nixlore.dev>
References: <64670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64670#issuecomment-511096317
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `PermissionsStartOnly=true` been used in #59358, so it should be fixed once that's merged.

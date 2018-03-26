From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.tarsum: Fix upstream import
Date: Mon, 26 Mar 2018 17:08:36 +0000
Message-ID: <37877.c376240247@nixpkgs.nixlore.dev>
In-Reply-To: <37877@nixpkgs.nixlore.dev>
References: <37877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37877#issuecomment-376240247
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has to be backported to 18.03 which is also impacted (this is due to the latest `docker-ce` update).

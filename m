From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix dockerTools.pullImage
Date: Mon, 29 Oct 2018 17:51:23 +0000
Message-ID: <30191.c434011896@nixpkgs.nixlore.dev>
In-Reply-To: <30191@nixpkgs.nixlore.dev>
References: <30191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30191#issuecomment-434011896
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Triage.
I close this PR since we are no longer use the `pull.sh` which has been replaced by Skopeo.
Also, I didn't observe this kind of issue with Skopeo (while I'm using image reproducible on images based on a pulled image).

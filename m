From: "dredozubov" <dredozubov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: 3.1.2 -> 3.1.2 and 2.16.5 split to helm 2 and 3
Date: Mon, 23 Mar 2020 22:06:19 +0000
Message-ID: <83219.c602881870@nixpkgs.nixlore.dev>
In-Reply-To: <83219@nixpkgs.nixlore.dev>
References: <83219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83219#issuecomment-602881870
X-GitHub-Login: dredozubov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it may look kinda awkward, but helm 2 and 3 are far from compatible and I'd argue that a significant amount of projects have yet to switch to helm 3, so it would be helpful to have the last revision of 2.* beside the primary 3.* for a time being.

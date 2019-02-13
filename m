From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/flannel: add kubernetes as storage backend (and fix test)
Date: Wed, 13 Feb 2019 16:21:38 +0000
Message-ID: <55649.c463264003@nixpkgs.nixlore.dev>
In-Reply-To: <55649@nixpkgs.nixlore.dev>
References: <55649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55649#issuecomment-463264003
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added an extra option `nodeName` to this PR, due to: https://github.com/coreos/flannel/issues/792#issuecomment-462797681
(https://github.com/NixOS/nixpkgs/pull/55649/commits/94136fdc1b6c0eb71d10b27a9a2cb597d73ca33e)

@GrahamcOfBorg test flannel

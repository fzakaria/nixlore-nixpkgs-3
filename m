From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Wed, 31 May 2017 14:42:20 +0000
Message-ID: <25426.c305208359@nixpkgs.nixlore.dev>
In-Reply-To: <25426@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#issuecomment-305208359
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have one additional change regarding proper cert generation, RBAC only mode and support for per service kubeconfig files and other smaller fixes, waiting on my unstable branch to be merged in here when I make pull request to matejc. These changes and DNS add-on by matejc would bring featureset the same as official kubernetes setup. Later e2e test integration follows in other pull requests.

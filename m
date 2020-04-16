From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.17.3 -> 1.18.0
Date: Thu, 16 Apr 2020 04:26:07 +0000
Message-ID: <83984.c614408263@nixpkgs.nixlore.dev>
In-Reply-To: <83984@nixpkgs.nixlore.dev>
References: <83984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83984#issuecomment-614408263
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM too. Whether this should be backported to 20.03 I'm not sure. I propose that we open an issue and deal with this discussion once and for all. I am inclined to say: Let's leave it up to the release managers for now. Then, for 20.09, add release notes that clarify that NixOS releases will now track the _latest_ major release of kubernetes, even within the stable release, due to the speed at which Kubernetes releases. The alternative, I think, is tracking ~2 kubernetes releases and switching around the default one every major release, but I think that's too much busywork.

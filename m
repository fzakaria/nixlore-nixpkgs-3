From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kustomize: 1.0.11 -> 2.0.1
Date: Fri, 15 Feb 2019 15:02:31 +0000
Message-ID: <55809.r204280610@nixpkgs.nixlore.dev>
In-Reply-To: <55809@nixpkgs.nixlore.dev>
References: <55809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55809#pullrequestreview-204280610
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zaninime I didn't include deps (using `dep2nix` initially) as there is a `vendor` directory in `kustomize` ; all the dependencies should already be in the source we check out. 

Any reason why you needed to add it ?

From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slirp4netns: init at v0.3.0-alpha.2
Date: Mon, 11 Feb 2019 15:14:37 +0000
Message-ID: <55446.c462363897@nixpkgs.nixlore.dev>
In-Reply-To: <55446@nixpkgs.nixlore.dev>
References: <55446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55446#issuecomment-462363897
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too have a private derivation of slirp4netns :) It looks like this + `enableParallelBuilding = true;`.
Please add me as the maintainer. I'm ok with 0.3.0-alpha.2.
I'd slightly prefer for it to be in `tools/networking` rather than in `applications/virtualization`.

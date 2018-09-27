From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Multi-Layered Docker Images
Date: Thu, 27 Sep 2018 15:14:19 +0000
Message-ID: <47411.c425131384@nixpkgs.nixlore.dev>
In-Reply-To: <47411@nixpkgs.nixlore.dev>
References: <47411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47411#issuecomment-425131384
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo there is also [`umoci`](https://umo.ci/) to build OCI images. But yeah, forgot about using `skopeo` in that use :angel:. I wanted to investigate using it to simplify the scripts too :stuck_out_tongue_closed_eyes:

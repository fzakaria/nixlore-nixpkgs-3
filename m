From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: use skopeo on the right platform
Date: Mon, 01 Jul 2019 10:08:49 +0000
Message-ID: <63865.c507202944@nixpkgs.nixlore.dev>
In-Reply-To: <63865@nixpkgs.nixlore.dev>
References: <63865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63865#issuecomment-507202944
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp I notice that on `master` (aka. https://github.com/NixOS/nixpkgs/commit/f3282c8d1e0ce6ba5d9f6aeddcfad51d879c7a4a#diff-f5fad34a5e280fe300df690ac61dc673), `dockerTools.examples.nginx` cannot build already. I am doing a bisect.

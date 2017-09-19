From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools.pullImage: use imageDigest
Date: Tue, 19 Sep 2017 15:16:26 +0000
Message-ID: <29505.c330573181@nixpkgs.nixlore.dev>
In-Reply-To: <29505@nixpkgs.nixlore.dev>
References: <29505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29505#issuecomment-330573181
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @nlewo! I just noticed that `pullImage` is also described in the docs (`docs/functions.xml`) - can you update it to mention that the digest is now required? Might also be a good idea to update the release notes with the same info.

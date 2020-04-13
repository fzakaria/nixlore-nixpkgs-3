From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipfs: workaround for upstream bug; other small fixes
Date: Mon, 13 Apr 2020 19:56:09 +0000
Message-ID: <29133.c613067876@nixpkgs.nixlore.dev>
In-Reply-To: <29133@nixpkgs.nixlore.dev>
References: <29133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29133#issuecomment-613067876
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elitak According to ipfs/go-ipfs#4214 (specifically [this comment](https://github.com/ipfs/go-ipfs/issues/4214#issuecomment-589231524)) the issue has been resolved. Can't we remove the `ipfs repo fsck`?

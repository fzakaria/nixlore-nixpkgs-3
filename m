From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix CUDA build
Date: Tue, 29 Dec 2026 11:08:17 +0000
Message-ID: <608174.c8183453372@nixpkgs.nixlore.dev>
In-Reply-To: <608174@nixpkgs.nixlore.dev>
References: <608174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608174#issuecomment-8183453372
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@laczek14 just cherry-pick this change in an overlay or a local nixpkg. The build is in the cache already (you can use hydra-check to check this, or vibecode a small script to check the cache since it's IMO not straightforward enough with CLI).

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix CUDA build
Date: Sun, 27 Dec 2026 21:46:40 +0000
Message-ID: <608174.c8131250154@nixpkgs.nixlore.dev>
In-Reply-To: <608174@nixpkgs.nixlore.dev>
References: <608174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608174#issuecomment-8131250154
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this something we should consider adding to our hooks or otherwise automating? Do you think it’ll be a common pattern across the software we build, or is this an artifact of them doing something odd or ill-advised?

Here it only triggers because it runs CMake in some nested fashion, making an unusual behavior. So I'd considering quite niche.

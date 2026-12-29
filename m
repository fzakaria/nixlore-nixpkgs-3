From: "ikv-ops" <ikv-ops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: make encoding ~1.5x faster by enabling AVX-512
Date: Tue, 29 Dec 2026 06:04:59 +0000
Message-ID: <608462.c8176233107@nixpkgs.nixlore.dev>
In-Reply-To: <608462@nixpkgs.nixlore.dev>
References: <608462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608462#issuecomment-8176233107
X-GitHub-Login: ikv-ops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> without AVX-512 instructions?

https://github.com/google/highway

>Applications using Highway can run on heterogeneous clouds or client devices, choosing the best available instruction set at runtime

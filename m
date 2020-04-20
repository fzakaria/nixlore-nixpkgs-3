From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numpy: set lapack,blas library names correctly
Date: Mon, 20 Apr 2020 21:16:44 +0000
Message-ID: <85631.c616814021@nixpkgs.nixlore.dev>
In-Reply-To: <85631@nixpkgs.nixlore.dev>
References: <85631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85631#issuecomment-616814021
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah Ah per https://github.com/NixOS/nixpkgs/pull/83888#issuecomment-616803809 a lack of patchelf and other things is probably causing the dlopen problems. So this PR should be doing enough on the numpy side.

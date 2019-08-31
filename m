From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Sat, 31 Aug 2019 09:41:42 +0000
Message-ID: <65041.c526816848@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-526816848
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah. never mind. i found this hard-coded flag in libtorch-ffi: https://github.com/hasktorch/hasktorch/blob/2f2a5e9e32389114d5768f8f934c45c19623baf3/libtorch-ffi/libtorch-ffi.cabal#L74-L78

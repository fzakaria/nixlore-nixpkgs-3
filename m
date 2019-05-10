From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install subversionClient
Date: Fri, 10 May 2019 05:35:53 +0000
Message-ID: <15483.c491162442@nixpkgs.nixlore.dev>
In-Reply-To: <15483@nixpkgs.nixlore.dev>
References: <15483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15483#issuecomment-491162442
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this reappeared on the latest nixos-unstable 
```
checking for linking Python extensions... gcc -pthread -shared -lgcc_s
checking for linking Python libraries... -lgcc_s
checking for apr_int64_t Python/C API format string...
configure: error: failed to recognize APR_INT64_T_FMT on this platform
```
though it seems fixed on hydra https://hydra.nixos.org/build/93456836

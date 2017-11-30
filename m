From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Thu, 30 Nov 2017 13:19:51 +0000
Message-ID: <31150.rc154071876@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r154071876
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -57,6 +57,154 @@ checksum can be then take from the failed build.
> [...]
> +  ```
> +
> +- Whether to print the commands sent to rustc when building
> +  (equivalent to `--verbose` in cargo:
> +
> +  ```
> +  hello_0_1_0.override { verbose = false; };
> +  ```

Where should users go to find the full collection of attrs that can be passed?

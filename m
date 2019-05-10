From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subversion: drop 1.8 / 1.9.9 -> 1.9.10 / 1.11.1 -> 1.12.0
Date: Fri, 10 May 2019 09:16:24 +0000
Message-ID: <61134.c491220644@nixpkgs.nixlore.dev>
In-Reply-To: <61134@nixpkgs.nixlore.dev>
References: <61134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61134#issuecomment-491220644
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting a build error:
> 
> ```
> ~ took 1m 10s
> ➜ home-manager build
> builder for '/nix/store/qch1sly7shsrzqjpjck6hca18bcvyaqq-subversion-1.12.0.drv' failed with exit code 1; last 10 log lines:
>   checking for ruby2.4... no
>   checking for ruby24... no
>   checking swig version... 3.0.12
>   configure: Configuring python swig binding
>   checking for Python includes... -I/nix/store/29xfvq39h5z7af90id0zaa4a09vgpsm7-python-2.7.16/include/python2.7
>   checking for compiling Python extensions... gcc -pthread -fPIC
>   checking for linking Python extensions... gcc -pthread -shared -lgcc_s
>   checking for linking Python libraries... -lgcc_s
>   checking for apr_int64_t Python/C API format string...
>   configure: error: failed to recognize APR_INT64_T_FMT on this platform
> cannot build derivation '/nix/store/xwrlgdkb9zsxngknmdgidrcqy4h46cxj-git-2.21.0.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/a5a9v5h8p8pa0w5spphdzi9z3xpcwl6b-home-manager-path.drv': 1 dependencies couldn't be built
> cannot build derivation '/nix/store/4p2kf1za17arbn6yb8b54rvmmsj7bisg-home-manager-generation.drv': 1 dependencies couldn't be built
> [29 built (1 failed)]
> error: build of '/nix/store/4p2kf1za17arbn6yb8b54rvmmsj7bisg-home-manager-generation.drv' failed
> ```

Same error on NixOS unstable.

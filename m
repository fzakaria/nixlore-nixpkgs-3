From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Python test driver: Python package and Sphinx docs
Date: Sun, 24 Nov 2019 09:46:57 +0000
Message-ID: <73496.rc349912895@nixpkgs.nixlore.dev>
In-Reply-To: <73496.rc347131588@nixpkgs.nixlore.dev>
References: <73496@nixpkgs.nixlore.dev> <73496.rc347131588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73496#discussion_r349912895
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/nixos_test_driver/nixos_test_driver.py b/nixos/lib/test-driver/nixos_test_driver/nixos_test_driver.py
> @@ -131,6 +139,8 @@ def retry(fn: Callable) -> None:
>  
>  
>  class Logger:
> +    """Logger class."""

The text is indeed useless and is merely for getting something in shown in Sphinx. Writing docstrings is out of scope.

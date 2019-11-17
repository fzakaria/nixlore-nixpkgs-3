From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Python test driver: Python package and Sphinx docs
Date: Sun, 17 Nov 2019 11:42:37 +0000
Message-ID: <73496.rc347131588@nixpkgs.nixlore.dev>
In-Reply-To: <73496.patch.94c6b6adf48d@nixpkgs.nixlore.dev>
References: <73496@nixpkgs.nixlore.dev> <73496.patch.94c6b6adf48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73496#discussion_r347131588
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/nixos_test_driver/nixos_test_driver.py b/nixos/lib/test-driver/nixos_test_driver/nixos_test_driver.py
> @@ -131,6 +139,8 @@ def retry(fn: Callable) -> None:
>  
>  
>  class Logger:
> +    """Logger class."""

I understand that these fields are needed and it is an extra-burden to document undocumented things just to make sphinx work. The text here is however completely redundant and it would be awesome to have an actual explanation how/what/why this exists/works. If you feel this is too much for this pull request, we should make it a ticket.

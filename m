From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Python test driver: Python package and Sphinx docs
Date: Sat, 16 Nov 2019 13:28:54 +0000
Message-ID: <73496.rc347091609@nixpkgs.nixlore.dev>
In-Reply-To: <73496.patch.94c6b6adf48d@nixpkgs.nixlore.dev>
References: <73496@nixpkgs.nixlore.dev> <73496.patch.94c6b6adf48d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73496#discussion_r347091609
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/nixos_test_driver/nixos_test_driver.py b/nixos/lib/test-driver/nixos_test_driver/nixos_test_driver.py
> @@ -278,9 +290,16 @@ def create_startcommand(args: Dict[str, str]) -> str:
>          return start_command
>  
>      def is_up(self) -> bool:
> +        """Check whether the machine is up and available."""
>          return self.booted and self.connected
>  
>      def log(self, msg: str) -> None:
> +        """Log the given ``msg``.

Does Sphinx also shows type annotations these days?

From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nixos integration test ports
Date: Tue, 05 Nov 2019 16:15:11 +0000
Message-ID: <72835.rc342653538@nixpkgs.nixlore.dev>
In-Reply-To: <72835.rc342646162@nixpkgs.nixlore.dev>
References: <72835@nixpkgs.nixlore.dev> <72835.rc342646162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72835#discussion_r342653538
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -642,6 +655,27 @@ def wait_for_x(self):
>                  if status == 0:
>                      return
>  
> +    def get_window_names(self):

hm... this thinking is very policy-like. Why suggest the user that this is only for internal use, if it is perfectly safe to call from test scripts?

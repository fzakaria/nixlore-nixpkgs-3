From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Wed, 26 Sep 2018 20:30:25 +0000
Message-ID: <47407.c424859054@nixpkgs.nixlore.dev>
In-Reply-To: <47407@nixpkgs.nixlore.dev>
References: <47407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47407#issuecomment-424859054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47407&attempt_id=c8c836bf-cb06-4cd3-997f-b08a5177960f)

Attempted: terraform

Partial log (click to expand)
```
github.com/hashicorp/terraform/vendor/github.com/hashicorp/go-plugin
github.com/hashicorp/terraform/vendor/github.com/hashicorp/go-getter
github.com/hashicorp/terraform/moduledeps
github.com/hashicorp/terraform/config
github.com/hashicorp/terraform/config/module
github.com/hashicorp/terraform/terraform
github.com/hashicorp/terraform/plugin
github.com/hashicorp/terraform/tools/terraform-bundle
builder for '/nix/store/x1vxybzxkd4wpwvww3s5lv27sw83pb5q-terraform-0.11.8.drv' failed with exit code 51
error: build of '/nix/store/x1vxybzxkd4wpwvww3s5lv27sw83pb5q-terraform-0.11.8.drv' failed
```

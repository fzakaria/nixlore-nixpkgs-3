From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform: update providers
Date: Fri, 03 Aug 2018 23:07:42 +0000
Message-ID: <44430.c410398003@nixpkgs.nixlore.dev>
In-Reply-To: <44430@nixpkgs.nixlore.dev>
References: <44430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44430#issuecomment-410398003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44430&attempt_id=c8d1bd8b-5815-456b-8eae-826ad9457e98)

Attempted: terraform_0_10-full, terraform-full, terragrunt

The following builds were skipped because they don't evaluate on x86_64-darwin: terraform-provider-libvirt

Partial log (click to expand)
```
find: '/nix/store/l7yr142pn3rh5naljhba5ld86gzag4nj-terragrunt-0.14.6': No such file or directory
find: '/nix/store/l7yr142pn3rh5naljhba5ld86gzag4nj-terragrunt-0.14.6': No such file or directory
find: '/nix/store/l7yr142pn3rh5naljhba5ld86gzag4nj-terragrunt-0.14.6': No such file or directory
find: '/nix/store/l7yr142pn3rh5naljhba5ld86gzag4nj-terragrunt-0.14.6': No such file or directory
find: '/nix/store/l7yr142pn3rh5naljhba5ld86gzag4nj-terragrunt-0.14.6': No such file or directory
find: '/nix/store/l7yr142pn3rh5naljhba5ld86gzag4nj-terragrunt-0.14.6': No such file or directory
find: '/nix/store/l7yr142pn3rh5naljhba5ld86gzag4nj-terragrunt-0.14.6': No such file or directory
/nix/store/zs0d2wz9szcji4pwl4vsallrmhlbav43-terraform-0.10.8
/nix/store/fcs65r60lcrgxaasdg3j4llq41w7vdd2-terraform-0.11.7
/nix/store/279hvydbp8590w3rj4r6na8hqlgfhq6f-terragrunt-0.14.6-bin
```

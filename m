From: "gurjeet" <gurjeet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Terraform out of date
Date: Sun, 03 Mar 2019 04:29:28 +0000
Message-ID: <56762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56762
X-GitHub-Login: gurjeet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`terraform version` reports it is out of date.

```
$ terraform version
Terraform v0.11.8

Your version of Terraform is out of date! The latest version
is 0.11.11. You can update by downloading from www.terraform.io/downloads.html
```


/cc @jgeerds @zimbatm @peterhoeg @kalbasit, since you guys are listed as maintainers on the package.
### Steps to reproduce

`terraform version`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(gurjeetsingh): `"nixpkgs-19.03pre154774.cefd0f7e86b"`
 - nixpkgs: `/Users/gurjeetsingh/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56762

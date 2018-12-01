From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sway-beta module: prevents cli args from getting to sway
Date: Sat, 01 Dec 2018 01:00:57 +0000
Message-ID: <51303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51303
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The wrapper around `sway` in the `sway-beta` module prevents the usage of cli args with sway, particularly flags for debugging, help, etc.

### Steps to reproduce

```
# activate the sway-beta module
sway --help
```

Notice that it just starts instead of displaying the help...

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51303

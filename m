From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc8 should be the default compiler
Date: Fri, 14 Jun 2019 14:34:27 +0000
Message-ID: <63126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63126
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
#53760 was merged into staging, but somehow got dropped.

It would be helpful if the process with the `staging` and `staging-next` branches was documented better. In case it already is documented, that should be more discoverable.
Maybe the [manual section](https://nixos.org/nixpkgs/manual/#submitting-changes-staging-branch) could be extended a little?

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63126

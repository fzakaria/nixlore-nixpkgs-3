From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: metrics job issues
Date: Wed, 01 Jan 2020 09:58:38 +0000
Message-ID: <76776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76776
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My wishlist; feel free to start on some of these yourself:

- [x] fix master with nix 2.3; it works with nix 2.2.2: [example](https://hydra.nixos.org/build/109271697#tabs-buildsteps)  (I had to downgrade that Hydra builder for now)
- [ ] investigate avoiding the impurity from the builder's nix version.  It just makes debugging the failures harder, e.g. now people (with nix >= 2.3) will be getting different errors than the Hydra job.
- [x] investigate getting better error outputs from the job.  IIRC now isn't an exception when you see
  > parse error: Invalid numeric literal at line 1, column 6

  without a good hint of what's wrong (at least what file is referred to).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76776

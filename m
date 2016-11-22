From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yarn2nix
Date: Tue, 22 Nov 2016 23:04:34 +0000
Message-ID: <20637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20637
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Facebook recently published [yarn](http://yarnpkg.com/), a package manager that behaves like Bundler and Cargo by having a lock file that describes the exact versions of all transitive dependencies.

I investigated the `yarn.lock` format, and was pleasantly surprised that it actually contains both direct download links to (and SHA1 hashes of) the `.tgz` files that make up packages.

I'm very much open to merge this with @svanderburg's `node2nix`, but I'm not sure that that's appropriate.

### Progress
- [x] Get yarn into nixpkgs (https://github.com/NixOS/nixpkgs/pull/20635)
- [ ] Finish implementing [yarn2nix](https://github.com/moretea/yarn2nix)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20637

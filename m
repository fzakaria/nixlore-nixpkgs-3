From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: init at 8.0.0
Date: Tue, 30 May 2017 21:32:13 +0000
Message-ID: <26262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26262
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Nodejs has just been released with a new major version which will become the next LTS version later this year.
Also the bundled `npm` version was updated to v5.0.0 which comes with new lockfile format.

[Release Notes nodejs](https://nodejs.org/en/blog/release/v8.0.0/)
[Release Notes npm](http://blog.npmjs.org/post/161081169345/v500)

###### Things done

- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26262
base-commit: 8b273b608d48989fa30a3a2fe56f362b314157b3

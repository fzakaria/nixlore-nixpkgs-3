From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Automate rustRegistry updates
Date: Tue, 05 Apr 2016 11:49:22 +0000
Message-ID: <14469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14469
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having to update rustRegistry manually is super annoying when you're developing in Rust.

I propose adding a script to nixpkgs that can generate the latest version, and then put a `.travis.yml` in a repo that calls the script and submits a PR, invoked daily by [Nightli.es](https://nightli.es/). Alternatively, it could be a cronjob running on nixos.org infrastructure. This would also be reusable for other packages.

cc @abbradar @trishume @jagajaga What do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14469

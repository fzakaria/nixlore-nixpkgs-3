From: "whiteley" <whiteley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chefdk: 0.10.0 -> 0.11.2
Date: Fri, 11 Mar 2016 01:36:38 +0000
Message-ID: <13828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13828
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing
- [x] Built on platform: NixOS
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

I used the upstream package [specification](https://github.com/chef/chef-dk/blob/master/omnibus/config/projects/chefdk.rb) and [dependencies](https://github.com/chef/chef-dk/blob/master/omnibus/config/software/chefdk.rb) to generate the contents of `Gemfile`. This seems like it gets us much closer to what people will expect from installing _chefdk_.

Fixes issue #12484

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13828
base-commit: cc53e62644db04ed4536e8bd1b54af1b2ead4d0f

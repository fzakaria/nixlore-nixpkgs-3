From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartgithg: install_freedesktop_items.sh: Permission denied
Date: Tue, 05 Mar 2019 19:40:36 +0000
Message-ID: <56878.c469829331@nixpkgs.nixlore.dev>
In-Reply-To: <56878@nixpkgs.nixlore.dev>
References: <56878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56878#issuecomment-469829331
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of bisect:
```
# only skipped commits left to test
# possible first bad commit: [d531da6f8ae7a8dab806bcd3211cd84d2d189d24] Merge pull request #54094 from rnhmjoj/shell
# possible first bad commit: [4eca960cb4ed5e68b93d112fd90623a5a2bae433] Merge #53946: attr: fix issues with 2.4.48
```

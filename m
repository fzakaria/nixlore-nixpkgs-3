From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Natron: init at 1.2.1
Date: Sun, 20 Sep 2015 02:46:01 +0000
Message-ID: <9846.c141731228@nixpkgs.nixlore.dev>
In-Reply-To: <9846@nixpkgs.nixlore.dev>
References: <9846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9846#issuecomment-141731228
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried to build on NixOS x86_64 with `nox-review pr 9846`:

```
[...]
From https://github.com/devernay/openfx-supportext
 * [new branch]      master     -> origin/master
 * [new tag]         Natron-0.9.6 -> Natron-0.9.6
Switched to a new branch 'fetchgit'
git revision is 0c079bafeab5750e6e26086c67c5947a0ce70097
git human-readable version is 1.9.0
Commit date is 2015-08-05 18:41:49 +0200
Deleted remote-tracking branch origin/master (was c68738a).
Deleted remote-tracking branch origin/gh-pages (was c71528b).
Deleted remote-tracking branch origin/master (was 6eb0a50).
output path ‘/nix/store/nllb1gijq8qv8857dgx6h2m17bw5gadm-openfx-misc’ should have r:sha256 hash ‘0zbwyxblkcyyyj45szhr2vhrbjwlpgcxm24pvp5048ns5rwxwbbh’, instead has ‘0iazhaycbcsv2vxzg9slh32bsvz1yj55453szybac97cm3g70i3k’
```

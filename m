From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: get it to build again on darwin
Date: Sat, 20 Apr 2019 07:40:06 +0000
Message-ID: <59260.c485067046@nixpkgs.nixlore.dev>
In-Reply-To: <59260@nixpkgs.nixlore.dev>
References: <59260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59260#issuecomment-485067046
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit fdbcf5ba36709b108302ae27c63e2c7be4e6bf05 (on master) includes an updated distutils patch. Should we backport that commit (and maybe commit 0bf2d63366cab1b006366831e581d52f5579090d too) to release-19.03?

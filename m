From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 17.1 -> 19
Date: Wed, 11 Jul 2018 15:58:12 +0000
Message-ID: <43357.c404222117@nixpkgs.nixlore.dev>
In-Reply-To: <43357@nixpkgs.nixlore.dev>
References: <43357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43357#issuecomment-404222117
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa It is in there, but it was failing to upgrade it because it was trying to upgrade the version to "19.0" instead of "19". It was getting that from Debian/Ubuntu ( https://repology.org/metapackage/rdma-core/versions ) who have mangled the version string.

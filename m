From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: 2.8.2 -> 2.8.4
Date: Mon, 26 Aug 2019 08:44:17 +0000
Message-ID: <67477.c524776195@nixpkgs.nixlore.dev>
In-Reply-To: <67477@nixpkgs.nixlore.dev>
References: <67477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67477#issuecomment-524776195
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is a failed checksum when building the following.

@GrahamcOfBorg build python27Packages.pytest-ansible python37Packages.pytest-ansible

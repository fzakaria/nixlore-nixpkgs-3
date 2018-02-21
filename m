From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix extensionPack's hash, fixes #34846
Date: Wed, 21 Feb 2018 12:25:38 +0000
Message-ID: <35271.c367310089@nixpkgs.nixlore.dev>
In-Reply-To: <35271@nixpkgs.nixlore.dev>
References: <35271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35271#issuecomment-367310089
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, virtualbox on master is already on 5.2 and the extension pack's hash is correctly hex-encoded. This was just a mistake in 13c7daac7d16ed3d1a12f775b127102ca1631e87 as can easily be seen by the length of the hash.

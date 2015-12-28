From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goPackages.inflect: add rev to package name
Date: Mon, 28 Dec 2015 18:31:17 +0000
Message-ID: <12002.c167622661@nixpkgs.nixlore.dev>
In-Reply-To: <12002@nixpkgs.nixlore.dev>
References: <12002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12002#issuecomment-167622661
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash change is worrying. `fetchFromBitBucket` already uses `fetchzip` to avoid tarball differences. Any idea what changed?

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-root-data: init at 2017-06-16
Date: Tue, 11 Jul 2017 19:53:44 +0000
Message-ID: <26613.c314553179@nixpkgs.nixlore.dev>
In-Reply-To: <26613@nixpkgs.nixlore.dev>
References: <26613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26613#issuecomment-314553179
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, the `DS`s are also obtainable via `unbound-anchor -F -a root.ds`, which fetches them from https://data.iana.org with pinned certificate.

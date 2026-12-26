From: "rrittste" <rrittste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/versitygw: init module
Date: Sat, 26 Dec 2026 14:47:38 +0000
Message-ID: <593874.rc5061102331@nixpkgs.nixlore.dev>
In-Reply-To: <593874.rc4778324142@nixpkgs.nixlore.dev>
References: <593874@nixpkgs.nixlore.dev> <593874.rc4778324142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593874#discussion_r5061102331
X-GitHub-Login: rrittste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/versitygw-check-s3.py b/nixos/tests/versitygw-check-s3.py

- Removed the Python helper.
- Now as aws cli commands directly in the test.

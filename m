From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amazon-init: add ec2.userData option to copy config only once (closes #41826)
Date: Wed, 14 Aug 2019 19:08:01 +0000
Message-ID: <52945.c521378163@nixpkgs.nixlore.dev>
In-Reply-To: <52945@nixpkgs.nixlore.dev>
References: <52945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52945#issuecomment-521378163
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use an option in addition to a nonce file, which seemed like a cleaner solution to me and also allows the use case of #66487.
Tests for EC2 still seem to be broken for me, so I haven't actually run them.

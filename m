From: "roconnor-blockstream" <roconnor-blockstream@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update protobuf and remove old versions
Date: Mon, 11 Sep 2017 20:06:49 +0000
Message-ID: <29134.c328643455@nixpkgs.nixlore.dev>
In-Reply-To: <29134@nixpkgs.nixlore.dev>
References: <29134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29134#issuecomment-328643455
X-GitHub-Login: roconnor-blockstream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trezord depends on protobuf 2.6 and is broken by this change.  Please restore protobuf2_6.

(cc @jb55)

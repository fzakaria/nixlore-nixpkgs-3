From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgcrypt: fix bad locking behavior introduced in update
Date: Mon, 18 Jun 2018 01:53:03 +0000
Message-ID: <42150.c397923587@nixpkgs.nixlore.dev>
In-Reply-To: <42150@nixpkgs.nixlore.dev>
References: <42150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42150#issuecomment-397923587
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like yes hangs w/o the patch--time to reconfirm with patch once timeout triggers!

Well, force-pushing it now hopefully the timeout result isn't too confusing when it completes :).

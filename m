From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgcrypt: fix bad locking behavior introduced in update
Date: Mon, 18 Jun 2018 15:11:28 +0000
Message-ID: <42150.c398088482@nixpkgs.nixlore.dev>
In-Reply-To: <42150@nixpkgs.nixlore.dev>
References: <42150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42150#issuecomment-398088482
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...But that's messy because staging doesn't have the commit from master/18.03 that disables tests that this fixes.  Blargh.

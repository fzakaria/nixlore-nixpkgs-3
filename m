From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs,bcachefs-tools: 20190123
Date: Sat, 09 Feb 2019 20:04:20 +0000
Message-ID: <54752.c462074934@nixpkgs.nixlore.dev>
In-Reply-To: <54752@nixpkgs.nixlore.dev>
References: <54752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54752#issuecomment-462074934
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a chance you can try to replicate koverstreet/bcachefs#16? If it doesn't occur without encryption you could cherry-pick #30333 (which isn't needed in initramfs and thus only necessary on the ISO used to install).

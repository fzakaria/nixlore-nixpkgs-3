From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs,bcachefs-tools: 20190123
Date: Sat, 09 Feb 2019 19:55:58 +0000
Message-ID: <54752.c462074365@nixpkgs.nixlore.dev>
In-Reply-To: <54752@nixpkgs.nixlore.dev>
References: <54752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54752#issuecomment-462074365
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running it fine right now, albeit with some changes currently, manually made a patch for the latest kernel stable version (`4.20.7`) since the `bcachefs` repository is somewhat behind on the latest stable. Personally, I tested `linux_testing_bcachefs` before I made the PR, since `bcachefs-tools` and `bcachefs` were out of sync beforehand. Though unecrypted from `bcachefs format`, as stated above.

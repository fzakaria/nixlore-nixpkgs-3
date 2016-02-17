From: "kklas" <kklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: imsm raid 1 cannot mount properly
Date: Wed, 17 Feb 2016 20:36:50 +0000
Message-ID: <13058.c185392968@nixpkgs.nixlore.dev>
In-Reply-To: <13058@nixpkgs.nixlore.dev>
References: <13058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13058#issuecomment-185392968
X-GitHub-Login: kklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix mounting issue with this: https://github.com/kklas/nixpkgs/commit/0e32206a8610bf76bf5e82af4f6dd510a83a3d1d#diff-5db4c0b09e81ad9ba088f5476fa6428e

Now the partition can mount normally, but there remains the issue of partition having to sync every time on boot.

From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veracrypt: 1.23-Hotfix-2 -> 1.24-Hotfix1
Date: Sat, 02 Nov 2019 17:06:31 +0000
Message-ID: <72409.c549062623@nixpkgs.nixlore.dev>
In-Reply-To: <72409@nixpkgs.nixlore.dev>
References: <72409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72409#issuecomment-549062623
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh now it's `/build/src/Crypto/jitterentropy-base-user.h:52:16: error: conflicting declaration 'typedef uint64 __u64'`
So apparently this needs 2 patches, the other one being
https://github.com/veracrypt/VeraCrypt/commit/3fa636d477119fff6e372074568edb42d038f508.patch

(sorry for all the iterations)

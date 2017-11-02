From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Upgrade OpenSSL for CVE-2017-3732, CVE-2017-3193
Date: Thu, 02 Nov 2017 19:24:04 +0000
Message-ID: <31147.c341531353@nixpkgs.nixlore.dev>
In-Reply-To: <31147@nixpkgs.nixlore.dev>
References: <31147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31147#issuecomment-341531353
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference: https://github.com/openssl/openssl/commit/a020f54c25985fc83e809daa15a3920731d39612#diff-c6d4516ecf80b8c5f05c60e476619d0d is the commit that breaks our patch. (thanks @manveru for digging it up)

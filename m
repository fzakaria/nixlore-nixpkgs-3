From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 6.0.12 -> 6.0.14
Date: Thu, 12 Dec 2019 00:07:48 +0000
Message-ID: <74260.c564789598@nixpkgs.nixlore.dev>
In-Reply-To: <74260@nixpkgs.nixlore.dev>
References: <74260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74260#issuecomment-564789598
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR to use `fetchpatch` for virtualbox itself and the guest additions.

The guest additions patches are a bit messy, as they need to reused with different prefixes and includes.

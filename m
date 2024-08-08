From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/ceph: Add a service module that enables the configuration of ceph through nixos
Date: Thu, 08 Aug 2024 17:18:08 +0000
Message-ID: <35299.c2276303271@nixpkgs.nixlore.dev>
In-Reply-To: <35299@nixpkgs.nixlore.dev>
References: <35299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35299#issuecomment-2276303271
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lejonet Ah OK, then it looks correct. It just not clear without comment whether pool deletion should fail because of `mon_allow_pool_delete` (I wasn't sure if that safeguard already existed when the test was written).

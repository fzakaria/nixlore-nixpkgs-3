From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 14.2.4 -> 14.2.5
Date: Tue, 07 Jan 2020 07:02:41 +0000
Message-ID: <77167.c571463073@nixpkgs.nixlore.dev>
In-Reply-To: <77167@nixpkgs.nixlore.dev>
References: <77167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77167#issuecomment-571463073
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and I'll probably set up a full backport of floklis fixes to ceph/rocksdb and this, if this passes review, since we really need to get this version in stable as well, and the changes should be safe. :)

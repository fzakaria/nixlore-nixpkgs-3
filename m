From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd: 3.3.1 -> 3.3.13
Date: Wed, 10 Jul 2019 00:45:58 +0000
Message-ID: <64548.c509862951@nixpkgs.nixlore.dev>
In-Reply-To: <64548@nixpkgs.nixlore.dev>
References: <64548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64548#issuecomment-509862951
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that test never worked to begin with. I've tossed a `waitUntilSucceeds` in there, doesn't seem too unreasonable for distributed systems.

@GrahamcOfBorg test etcd etcd-cluster

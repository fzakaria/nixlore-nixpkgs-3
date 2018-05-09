From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reworked Cassandra Module
Date: Wed, 09 May 2018 09:52:21 +0000
Message-ID: <31410.c387686492@nixpkgs.nixlore.dev>
In-Reply-To: <31410@nixpkgs.nixlore.dev>
References: <31410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31410#issuecomment-387686492
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bfrog This _is_ working! We don't use it in production atm, as we are in alpha phase. Hence, I haven't played around and cleaned up cluster-setups. But for simple single-machine setups it works like a charm. (NixOS-tests for multi-cluster setups are there, so it should be working.)

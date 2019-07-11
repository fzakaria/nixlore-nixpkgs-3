From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: 1.6.1 -> 1.7
Date: Thu, 11 Jul 2019 14:20:08 +0000
Message-ID: <64614.r260731279@nixpkgs.nixlore.dev>
In-Reply-To: <64614@nixpkgs.nixlore.dev>
References: <64614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64614#pullrequestreview-260731279
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The patch we fetched unfortunately touched the lock file, so it won't apply.

What we can do is modify the patch by deleting the hunk that touches that file,
and having it locally in nixpkgs.

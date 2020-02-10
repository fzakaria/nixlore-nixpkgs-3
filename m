From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libarchive: link to zstd (split zstd output)
Date: Mon, 10 Feb 2020 11:51:17 +0000
Message-ID: <78910.c584086502@nixpkgs.nixlore.dev>
In-Reply-To: <78910@nixpkgs.nixlore.dev>
References: <78910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78910#issuecomment-584086502
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This potentially breaks some things depending on zstd that can't deal with the split output. I should check what they are

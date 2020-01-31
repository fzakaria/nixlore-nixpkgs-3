From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] r-modules/generic-builder: Add missing iconv library to fix build on darwin
Date: Fri, 31 Jan 2020 19:26:33 +0000
Message-ID: <78965.r351724986@nixpkgs.nixlore.dev>
In-Reply-To: <78965@nixpkgs.nixlore.dev>
References: <78965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78965#pullrequestreview-351724986
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please don't add that package in the generic builder. Add it to `SparseM`, which actually needs it.

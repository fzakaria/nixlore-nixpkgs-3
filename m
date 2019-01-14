From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: 0.7.0 -> 0.8.0
Date: Mon, 14 Jan 2019 02:58:09 +0000
Message-ID: <53907.c453891998@nixpkgs.nixlore.dev>
In-Reply-To: <53907@nixpkgs.nixlore.dev>
References: <53907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53907#issuecomment-453891998
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like bcc was broken when the BPF target stopped being included in LLVM (see ff22d90308d404dede8319fa6e22502ea058d3aa for related fallout re:dropping AMDGPU target).  Will issue PR to re-add it / discuss, shortly.

From: "inomish" <inomish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Mon, 07 Dec 2026 17:16:01 +0000
Message-ID: <576743.c7490053320@nixpkgs.nixlore.dev>
In-Reply-To: <576743@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#issuecomment-7490053320
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207171601.85p8k2uBPIup0FYDTnnqPMyk3p1CNEqq6DC6gfmN9sQ@z>

This new version crashes for me on svelte files with html tags, steps to reproduce
1. Open editor
2. Write any html tags
3. Segfault
I tried the appImage provided by upstream, it did not have this issue

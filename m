From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: stop pinning metadata.json
Date: Mon, 21 Dec 2026 11:06:31 +0000
Message-ID: <601536.r6439034641@nixpkgs.nixlore.dev>
In-Reply-To: <601536@nixpkgs.nixlore.dev>
References: <601536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601536#pullrequestreview-6439034641
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm that the source hash for every extension version matches.

EGO writes metadata.json only once at upload. It seems that the description edits are displayed on the website but don't actually update in the download zip.

Reviewed-by: honnip <honnip@users.noreply.github.com>

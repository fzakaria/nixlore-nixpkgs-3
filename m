From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: patch php and sh shebangs
Date: Wed, 16 Dec 2026 00:10:18 +0000
Message-ID: <601317.r6362549817@nixpkgs.nixlore.dev>
In-Reply-To: <601317@nixpkgs.nixlore.dev>
References: <601317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601317#pullrequestreview-6362549817
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diffoscope shows new shebangs and store paths changes.
Also rg for shebangs, all the ones that are left are in a __test__ directory, so seems fine to leave them.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>

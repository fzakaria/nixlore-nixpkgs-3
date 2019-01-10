From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 56: systemd-239: 3 advisories
Date: Thu, 10 Jan 2019 19:52:03 +0000
Message-ID: <52250.c453230705@nixpkgs.nixlore.dev>
In-Reply-To: <52250@nixpkgs.nixlore.dev>
References: <52250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52250#issuecomment-453230705
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, right, https://github.com/systemd/systemd-stable/commit/1a05ff4948d778280ec155a9abe69d3360bfddd9 is included in `239-12~bpo9+1`. I'll push that together with the fix for #53755.

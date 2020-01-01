From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: fix RA time unit confusion
Date: Wed, 01 Jan 2020 23:35:06 +0000
Message-ID: <76798.c570092877@nixpkgs.nixlore.dev>
In-Reply-To: <76798@nixpkgs.nixlore.dev>
References: <76798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76798#issuecomment-570092877
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now uses `fetchpatch` to get the patch from upstream, where it was just committed.

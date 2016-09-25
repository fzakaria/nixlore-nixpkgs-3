From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: fix cve-2015-8863
Date: Sun, 25 Sep 2016 00:05:54 +0000
Message-ID: <18936.c249394484@nixpkgs.nixlore.dev>
In-Reply-To: <18936@nixpkgs.nixlore.dev>
References: <18936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18936#issuecomment-249394484
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that there's already #18908. You've added the patch correctly but the CVE-2016-4074 patch from https://github.com/stedolan/jq/issues/1136 should also be applied.

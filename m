From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [17.09] Apache Spark address CVE-2017-12612
Date: Thu, 11 Jan 2018 22:25:34 +0000
Message-ID: <33740.c357081681@nixpkgs.nixlore.dev>
In-Reply-To: <33740@nixpkgs.nixlore.dev>
References: <33740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33740#issuecomment-357081681
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I backported ae9a7c4 to fix the `check-meta.nix` result. `knownVulnerabilities` is used across the 17.09 branch and it seems so far nobody did run into this issue.

From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdm: 1.1.11 -> 1.1.12
Date: Mon, 04 Mar 2019 11:24:59 +0000
Message-ID: <56755.c469218339@nixpkgs.nixlore.dev>
In-Reply-To: <56755@nixpkgs.nixlore.dev>
References: <56755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56755#issuecomment-469218339
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needs backport to 19.03 because of CVE fix: CVE-2013-2179 (quite old, but looks like we didn't apply the  patch mentioned in the release notes to our current version).

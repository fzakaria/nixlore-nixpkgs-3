From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: apply patch for CVE 2018-18751
Date: Fri, 05 Apr 2019 09:45:05 +0000
Message-ID: <58997.c480215114@nixpkgs.nixlore.dev>
In-Reply-To: <58997@nixpkgs.nixlore.dev>
References: <58997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58997#issuecomment-480215114
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so fetchPatch worked on MacOS but not Linux. I was able to reproduce the issue on NixOS and it was fixed after switching to fetchUrl. PR is up to date.

From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p7zip: 9.38 -> 15.14.1
Date: Sat, 09 Apr 2016 16:45:31 +0000
Message-ID: <14191.c207817096@nixpkgs.nixlore.dev>
In-Reply-To: <14191@nixpkgs.nixlore.dev>
References: <14191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14191#issuecomment-207817096
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The delta contains a fix for https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2015-1038 which affects p7zip since 0.9.20 (fix occurs in 15.10), so the version in release is still vulnerable. I'll cherry-pick this onto the release branch.

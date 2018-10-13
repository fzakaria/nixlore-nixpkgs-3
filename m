From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-headers: 1.1.82.0 -> 1.1.85
Date: Sat, 13 Oct 2018 12:08:50 +0000
Message-ID: <47702.c429536752@nixpkgs.nixlore.dev>
In-Reply-To: <47702@nixpkgs.nixlore.dev>
References: <47702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47702#issuecomment-429536752
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji Please don't merge automated updates without doing at least some checking. In particular, @r-ryantm does not check if dependent packages still build. I've had to fix NixOS modules in the past because arguments changed and the package bump was blindly merged. Furthermore, changelogs should also be read to check if this release fixes any security vulnerabilities that need to be backported etc.

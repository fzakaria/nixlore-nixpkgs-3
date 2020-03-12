From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: 1.9.1 -> 1.9.2
Date: Thu, 12 Mar 2020 23:07:32 +0000
Message-ID: <82437.c598471031@nixpkgs.nixlore.dev>
In-Reply-To: <82437@nixpkgs.nixlore.dev>
References: <82437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82437#issuecomment-598471031
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais do you think this is worth backporting to 19.09 & 20.03? Upstream maintainer describes this as *slim opportunity for out-of-bound write* vs. CVE score 8.1 vs. lot of rebuilds.

From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imagemagick6: 6.9.10-68 -> 6.9.10-69, imagemagick7: 7.0.8-68 -> 7.0.9-0
Date: Fri, 01 Nov 2019 16:07:14 +0000
Message-ID: <72098.c548845897@nixpkgs.nixlore.dev>
In-Reply-To: <72098@nixpkgs.nixlore.dev>
References: <72098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72098#issuecomment-548845897
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I think this PR doesn't worsen the situation, `gscan2pdf` was already broken before, but it hopefully fixes some CVEs in between. WDYT?

This might also need backporting to 19.09.

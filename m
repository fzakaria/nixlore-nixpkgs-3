From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: 1.14.0 -> 1.14.1
Date: Fri, 16 Nov 2018 19:57:43 +0000
Message-ID: <50437.r175957412@nixpkgs.nixlore.dev>
In-Reply-To: <50437@nixpkgs.nixlore.dev>
References: <50437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50437#pullrequestreview-175957412
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I just tested rebuilding v1.14.0 with the suggested URL changes and it succeeded (404 on the first url then fetchurl tries the second one).
It will prevent failure on the next release.

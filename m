From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: 6.1.4.2 -> 6.1.5.2, 6.2.1.2
Date: Fri, 15 Mar 2019 06:52:46 +0000
Message-ID: <57266.c473178357@nixpkgs.nixlore.dev>
In-Reply-To: <57266@nixpkgs.nixlore.dev>
References: <57266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57266#issuecomment-473178357
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm all for backporting if the current version is obsolete. We can consider the missing tests a bug and just "deal with it" until fixed (if fixed); it's far from the worst, we have 1536 occurrences of `doCheck = false;` in nixpkgs :/

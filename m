From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking: Fix timeout when `lo` has aliased IPs
Date: Fri, 06 Jul 2018 19:46:58 +0000
Message-ID: <43125.c403129782@nixpkgs.nixlore.dev>
In-Reply-To: <43125@nixpkgs.nixlore.dev>
References: <43125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43125#issuecomment-403129782
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solution is a basically a duplication of https://github.com/NixOS/nixpkgs/pull/28730 in the second needed place.

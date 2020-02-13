From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arrow-cpp: 0.15.1 -> 0.16.0
Date: Thu, 13 Feb 2020 05:39:53 +0000
Message-ID: <79817.c585560819@nixpkgs.nixlore.dev>
In-Reply-To: <79817@nixpkgs.nixlore.dev>
References: <79817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79817#issuecomment-585560819
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this breaks pyarrow, and the jemalloc-disable-shared.patch needs to be updated too.

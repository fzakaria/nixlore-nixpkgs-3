From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix #16243
Date: Thu, 16 Jun 2016 09:20:13 +0000
Message-ID: <16245.c226432843@nixpkgs.nixlore.dev>
In-Reply-To: <16245@nixpkgs.nixlore.dev>
References: <16245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16245#issuecomment-226432843
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We either need to pass the exceptions to `catch_conflicts.py` or simply add `wheel` there as exception. I say we go for the latter (see #16267).

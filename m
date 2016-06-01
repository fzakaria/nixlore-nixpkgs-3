From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aria2: 1.22.0 -> 1.23.0, uget: 2.0.5 -> 2.0.8
Date: Wed, 01 Jun 2016 11:59:40 +0000
Message-ID: <15842.c222971348@nixpkgs.nixlore.dev>
In-Reply-To: <15842@nixpkgs.nixlore.dev>
References: <15842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15842#issuecomment-222971348
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis was failing to build with an error mentioning `uget`. So I am updating `uget` too.

Travis still fails, but it does not seem related to this PR anymore.

On my system both packages build without problems.

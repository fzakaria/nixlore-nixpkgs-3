From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Normalize bootstrapping
Date: Fri, 13 Jan 2017 13:12:57 +0000
Message-ID: <21415.r16565363@nixpkgs.nixlore.dev>
In-Reply-To: <21415@nixpkgs.nixlore.dev>
References: <21415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21415#pullrequestreview-16565363
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Review of "linux stdenv: Utilize overrides and prevStage better":

Why does this change `gcc.cc` to `gcc-unwrapped`?

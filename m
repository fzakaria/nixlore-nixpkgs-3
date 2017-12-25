From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin stdenv: Make stdenv.cc, not stdenv itself, bring in libcxx
Date: Mon, 25 Dec 2017 05:35:12 +0000
Message-ID: <33042.r85460882@nixpkgs.nixlore.dev>
In-Reply-To: <33042@nixpkgs.nixlore.dev>
References: <33042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33042#pullrequestreview-85460882
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have not tested, but the changes look good.

The title seems misleading, as stdenv still brings libcxx, but stdenvNoCC no longer does.

Reviewed-by: orivej <orivej@users.noreply.github.com>

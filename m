From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove uses of gzip that might capture build time
Date: Tue, 20 Dec 2016 14:52:45 +0000
Message-ID: <21306.c268262553@nixpkgs.nixlore.dev>
In-Reply-To: <21306@nixpkgs.nixlore.dev>
References: <21306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21306#issuecomment-268262553
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could instead set the `GZIP` environment variable in stdenv to add the `n` flag to all invocations.

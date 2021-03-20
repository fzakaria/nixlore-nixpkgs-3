From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: enable PGRP_PIPE when building on recent kernels as well #77055
Date: Sat, 20 Mar 2021 20:00:20 +0000
Message-ID: <77196.c803455498@nixpkgs.nixlore.dev>
In-Reply-To: <77196@nixpkgs.nixlore.dev>
References: <77196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77196#issuecomment-803455498
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still results in `autoconf: command not found` nondeterministically due to a timestamp issue. See #115177.

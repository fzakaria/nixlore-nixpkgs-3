From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perf: Allow proceeding in build even if patch fails.
Date: Fri, 07 Feb 2014 20:25:08 +0000
Message-ID: <1702.c34498302@nixpkgs.nixlore.dev>
In-Reply-To: <1702@nixpkgs.nixlore.dev>
References: <1702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1702#issuecomment-34498302
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be better to check kernel.version and patch (or not) based on that?

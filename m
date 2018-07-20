From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell support '--profiling-detail` and `--library-profiling-detail'
Date: Fri, 20 Jul 2018 06:58:17 +0000
Message-ID: <13798.c406507275@nixpkgs.nixlore.dev>
In-Reply-To: <13798@nixpkgs.nixlore.dev>
References: <13798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13798#issuecomment-406507275
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `profilingDetail` attribute controls this setting. If unset, the default is `profilingDetail = "all-functions"`.

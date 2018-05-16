From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 0.13
Date: Wed, 16 May 2018 17:41:16 +0000
Message-ID: <40525.c389604995@nixpkgs.nixlore.dev>
In-Reply-To: <40525@nixpkgs.nixlore.dev>
References: <40525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40525#issuecomment-389604995
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this breaks the build of tensorflow and would require us to bump it to 1.8  according to discussion in #40205 . I'd rather wait for someone familiar with tensorflow to test if 1.8 really works before we merge this.

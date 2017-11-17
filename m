From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] makeWrapper: add --set-default
Date: Fri, 17 Nov 2017 12:51:47 +0000
Message-ID: <31767.c345235908@nixpkgs.nixlore.dev>
In-Reply-To: <31767@nixpkgs.nixlore.dev>
References: <31767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31767#issuecomment-345235908
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea! `--set-default` is a clear win for clarity, but `--set-eval` is not good enough to be used instead of `--run`, I'll delete it.

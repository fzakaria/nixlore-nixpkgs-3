From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: kernel: Add kernels with rt patchset
Date: Fri, 12 Apr 2019 16:09:22 +0000
Message-ID: <59268.c482632210@nixpkgs.nixlore.dev>
In-Reply-To: <59268@nixpkgs.nixlore.dev>
References: <59268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59268#issuecomment-482632210
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus Yes this can definitively be broken by updating the original kernels. That's why I would not even build this on hydra and only make it available in nixpkgs as an expression.

If there's a possibility to opt out on hydra for these attributes.

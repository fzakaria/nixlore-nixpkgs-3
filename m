From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: patch runfiles.bash to include defaultShellPath in PATH
Date: Wed, 25 Jul 2018 17:38:24 +0000
Message-ID: <44079.c407836358@nixpkgs.nixlore.dev>
In-Reply-To: <44079@nixpkgs.nixlore.dev>
References: <44079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44079#issuecomment-407836358
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch `rules_typescript` was fixed upstream to use the default shell in https://github.com/bazelbuild/rules_typescript/commit/83c491d918d155ba7d82f3d03de8613c96ffbd8d But I still think we should go for this patch as it could be affecting other rules that I'm not aware of at this time.

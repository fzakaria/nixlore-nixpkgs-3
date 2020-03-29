From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Ignore error of symlink
Date: Sun, 29 Mar 2020 01:02:25 +0000
Message-ID: <83605.c605541014@nixpkgs.nixlore.dev>
In-Reply-To: <83605@nixpkgs.nixlore.dev>
References: <83605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83605#issuecomment-605541014
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This code was last changed by @Infinisil in https://github.com/NixOS/nixpkgs/commit/8d4509e34d85501dca2eed1a2dfbd5c0611b0f5b.

@Infinisil Is it possible that there was a bug introduced in https://github.com/NixOS/nixpkgs/commit/8d4509e34d85501dca2eed1a2dfbd5c0611b0f5b for when there are multiple `*.dylib` files that have the same name?

Is the fix that @junjihashimoto is proposing here correct?

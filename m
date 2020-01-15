From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: 0.10.6 -> 0.11
Date: Wed, 15 Jan 2020 07:35:55 +0000
Message-ID: <77483.c574534227@nixpkgs.nixlore.dev>
In-Reply-To: <77483@nixpkgs.nixlore.dev>
References: <77483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77483#issuecomment-574534227
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting with this version the `.git` dir is required when building from a checkout even if we don't care about setting the version and commit.

Patching the configure and makefile looks non-trivial and might be bit fragile for a pre-1.0.0 upstream.

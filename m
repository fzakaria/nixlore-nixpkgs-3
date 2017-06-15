From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandas: add 'which' dependency
Date: Thu, 15 Jun 2017 16:39:34 +0000
Message-ID: <26576.c308797773@nixpkgs.nixlore.dev>
In-Reply-To: <26576@nixpkgs.nixlore.dev>
References: <26576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26576#issuecomment-308797773
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When does it need `which` during runtime? No issues showed up when building it in a sandbox and running the tests in it. If its straightforward to patch, then by all means, do so. Note that we don't always add every dependency; just what is considered needed for typical usage.

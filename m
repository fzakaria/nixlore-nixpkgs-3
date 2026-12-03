From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvisor: 20261207.4 -> 20261223.0
Date: Thu, 03 Dec 2026 21:08:07 +0000
Message-ID: <596457.c7392334882@nixpkgs.nixlore.dev>
In-Reply-To: <596457@nixpkgs.nixlore.dev>
References: <596457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596457#issuecomment-7392334882
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203210807.VfhEK3YuolXOwUWWJmvrlIuvjhM3xXLYR85AJDi5WYY@z>

This doesn't actually work -- recent gVisor requires some sidecars that aren't being built.

I've rewritten the package to use Bazel and build all sidecars in #597243.

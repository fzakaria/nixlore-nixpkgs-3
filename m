From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: enable stackprotection hardening
Date: Tue, 13 Sep 2016 04:56:05 +0000
Message-ID: <18522.c246573817@nixpkgs.nixlore.dev>
In-Reply-To: <18522@nixpkgs.nixlore.dev>
References: <18522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18522#issuecomment-246573817
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have not seen any build failures on our hydra either, so should be safe.

I've created a staging-16.09 branch. Can somebody please add a jobset to Hydra?

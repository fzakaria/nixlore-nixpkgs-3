From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-ndk: Output Limit Exceeded on Hydra
Date: Fri, 08 Jun 2018 15:40:17 +0000
Message-ID: <41704.c395800960@nixpkgs.nixlore.dev>
In-Reply-To: <41704@nixpkgs.nixlore.dev>
References: <41704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41704#issuecomment-395800960
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But we have cross jobs that it would be really nice to get working:

https://hydra.nixos.org/jobset/nixpkgs/cross-trunk#tabs-jobs

Cross frequently breaks on master & it would be nice to have some stable enough tests that we can make them block channel updates.

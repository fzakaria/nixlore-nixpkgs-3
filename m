From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.3.0 -> 2.3.1
Date: Thu, 05 Mar 2015 11:15:34 +0000
Message-ID: <6663.c77347034@nixpkgs.nixlore.dev>
In-Reply-To: <6663@nixpkgs.nixlore.dev>
References: <6663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6663#issuecomment-77347034
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'm not merging PRs that say "I didn't test this".

Anyway, my understanding of the `mass-rebuild`  label is that it's for patches that change `stdenv`. A git update certainly causes many rebuilds, but it's not a `stdenv` change and the majority of builds in Nixpkgs will be unaffected by this update.

From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs_1_8: 1.8.5 -> 1.8.6
Date: Wed, 15 Apr 2020 08:32:11 +0000
Message-ID: <84968.r393564260@nixpkgs.nixlore.dev>
In-Reply-To: <84968@nixpkgs.nixlore.dev>
References: <84968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84968#pullrequestreview-393564260
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would like to defer this until the 1.8.6 release or at least split it off such that 1.8.5 is used on compatible kernels and 1.8.6pre* is used only on 5.6 kernels. When deployed, AFS is usually a central piece of infrastructure and pre-releases had issues in the past. So, I wouldn't like to surprise anyone with a breaking minor release update.

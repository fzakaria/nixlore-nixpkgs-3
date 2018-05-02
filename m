From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.31.1 -> 2.32
Date: Wed, 02 May 2018 12:23:36 +0000
Message-ID: <39830.c385959760@nixpkgs.nixlore.dev>
In-Reply-To: <39830@nixpkgs.nixlore.dev>
References: <39830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39830#issuecomment-385959760
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't do major upgrades of util-linux on release branches. It would be better to cherry-pick the patch for the CVE, if available.

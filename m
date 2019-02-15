From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.dconf: fix build on Darwin
Date: Fri, 15 Feb 2019 20:35:52 +0000
Message-ID: <55800.r204428593@nixpkgs.nixlore.dev>
In-Reply-To: <55800@nixpkgs.nixlore.dev>
References: <55800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55800#pullrequestreview-204428593
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good! If you want to avoid waiting for staging, this could go directly to master if you make it conditional on stdenv.isDarwin

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>

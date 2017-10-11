From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Wed, 11 Oct 2017 01:51:33 +0000
Message-ID: <30284.c335657879@nixpkgs.nixlore.dev>
In-Reply-To: <30284@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#issuecomment-335657879
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it because NIX_PATH is not set correctly? We can set that manually to get you back to a working system.

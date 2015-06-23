From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 1.7.12 -> 1.7.20.1 (update package for CVE patch)
Date: Tue, 23 Jun 2015 03:43:29 +0000
Message-ID: <8463.c114345690@nixpkgs.nixlore.dev>
In-Reply-To: <8463@nixpkgs.nixlore.dev>
References: <8463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8463#issuecomment-114345690
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to answer, your assumptions about being minor bugfixes/security patches between 1.7.12 and 1.7.20.1 is correct. We internally have jruby165 in our nixbang scripts, but they are all under our control, so not a big deal. Pushed the changes requested. Thanks.

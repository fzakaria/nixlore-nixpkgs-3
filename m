From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Mon, 16 Sep 2019 22:44:19 +0000
Message-ID: <66496.c531986544@nixpkgs.nixlore.dev>
In-Reply-To: <66496@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#issuecomment-531986544
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm undecided, i mean multiple version support might be helpful for us, but we will just use overlay if this will not get merged and there is decision to only support latest version. My thought is that nixpkgs monorepo has too much stuff anyway, and should be split and in that case having single version is reasonable decision.

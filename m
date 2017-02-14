From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: fix build on macOS
Date: Tue, 14 Feb 2017 09:15:36 +0000
Message-ID: <22741.c279650650@nixpkgs.nixlore.dev>
In-Reply-To: <22741@nixpkgs.nixlore.dev>
References: <22741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22741#issuecomment-279650650
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We only removed the CocoaAgg backend. The other ones were kept since they have only been depreciated.

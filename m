From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network-interfaces: Add the ability to create bond devices
Date: Mon, 30 Dec 2013 13:24:00 +0000
Message-ID: <1432.c31345451@nixpkgs.nixlore.dev>
In-Reply-To: <1432@nixpkgs.nixlore.dev>
References: <1432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1432#issuecomment-31345451
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really like the dependency on busybox here. (ifenslave)
Aren't all busybox utilities just simplified copies of "real" utils?

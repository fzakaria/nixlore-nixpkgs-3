From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openstack Keystone from Liberty to Ocata
Date: Thu, 18 May 2017 06:07:18 +0000
Message-ID: <25752.c302309920@nixpkgs.nixlore.dev>
In-Reply-To: <25752@nixpkgs.nixlore.dev>
References: <25752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25752#issuecomment-302309920
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know if importing the modules is supported and if importing the modules is commonly done? If either is none, then we can package keystone as an application, and you can use pypi2nix for it in-tree without problems.

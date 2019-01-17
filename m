From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktops: deduplicate removePackagesByName
Date: Thu, 17 Jan 2019 08:55:30 +0000
Message-ID: <54124.c455092323@nixpkgs.nixlore.dev>
In-Reply-To: <54124@nixpkgs.nixlore.dev>
References: <54124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54124#issuecomment-455092323
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure whether it is okay to keep it in gnome3.

Perhaps keep it under the `desktopManager` module, not perfect, but suits the current usage at least?

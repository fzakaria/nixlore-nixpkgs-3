From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Fetch sources
Date: Fri, 09 Feb 2018 15:23:13 +0000
Message-ID: <34755.c364464031@nixpkgs.nixlore.dev>
In-Reply-To: <34755@nixpkgs.nixlore.dev>
References: <34755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34755#issuecomment-364464031
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a different package called: common-updater in nixpkgs. I think we should have only one of the two in our repo.

Indeed. We should update that one. The main advantage of this script is that it locates the file to edit without the need of a `.meta.position` field.

From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.16.3 -> 1.17.7 - WIP
Date: Mon, 12 Dec 2016 19:58:04 +0000
Message-ID: <21093.r12536044@nixpkgs.nixlore.dev>
In-Reply-To: <21093@nixpkgs.nixlore.dev>
References: <21093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21093#pullrequestreview-12536044
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would recommend sticking with the vendor's Qt libraries unless you know they won't work. It is generally a lot of trouble to keep Qt versions in sync because there is no binary compatibility between versions. Also, Qt has a commercial license which allows vendors to make incompatible downstream patches.

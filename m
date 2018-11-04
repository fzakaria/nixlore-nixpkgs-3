From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: support package=mysql57
Date: Sun, 04 Nov 2018 09:40:12 +0000
Message-ID: <49735.c435655238@nixpkgs.nixlore.dev>
In-Reply-To: <49735@nixpkgs.nixlore.dev>
References: <49735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49735#issuecomment-435655238
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a problem with this solution: it won't work for MySQL versions that are older than the current `pkgs.mysql57`, because of the way the package versions are compared. I'll need to improve this.

From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restya-board: Restya board config fix
Date: Thu, 05 Dec 2019 04:33:56 +0000
Message-ID: <74763.c561964443@nixpkgs.nixlore.dev>
In-Reply-To: <74763@nixpkgs.nixlore.dev>
References: <74763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74763#issuecomment-561964443
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately no. Restya-board seems to have no knowledge of its own installed version and I found no possibility to extract that information out of the nix store.
Here's the section on upgrading in [restya-board's readme](https://github.com/RestyaPlatform/board#upgrade), which is basically just links to the sql-files to apply.

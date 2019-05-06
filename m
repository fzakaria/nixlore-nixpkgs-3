From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termshark: init at 1.0.0
Date: Mon, 06 May 2019 14:35:52 +0000
Message-ID: <60417.r234014537@nixpkgs.nixlore.dev>
In-Reply-To: <60417@nixpkgs.nixlore.dev>
References: <60417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60417#pullrequestreview-234014537
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

![2019-05-06_07-30](https://user-images.githubusercontent.com/87115/57232255-0db00c00-6fd1-11e9-9b6f-60870231d2f1.png)
You seem to be missing the version number in the binary. Please set the ldflags similarly to how termshark's author has done [here](https://github.com/gcla/termshark/blob/0d6385ff14eabe847cda78df449d98e17df79f5b/.goreleaser.yml#L25-L26). There are references in nixpkgs you can use for inspiration such as [jx](https://github.com/NixOS/nixpkgs/blob/07bb4a494c24c50f01b1d37d0d2d53c9c89a51dd/pkgs/applications/networking/cluster/jx/default.nix#L23-L27).

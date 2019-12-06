From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parted: 3.2 -> 3.3
Date: Fri, 06 Dec 2019 18:12:51 +0000
Message-ID: <74380.c562680598@nixpkgs.nixlore.dev>
In-Reply-To: <74380@nixpkgs.nixlore.dev>
References: <74380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74380#issuecomment-562680598
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@malbarbo I think this PR would better be changed to be PR'd against the `staging` branch, because it triggers rebuilds of a lot of big packages (e.g. apparently all of gnome3 and xfce) (see [this](https://nixos.org/nixpkgs/manual/#submitting-changes-master-branch) for details).

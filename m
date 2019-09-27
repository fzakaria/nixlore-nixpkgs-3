From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/pantheon: use Pantheon's greeter
Date: Fri, 27 Sep 2019 12:18:17 +0000
Message-ID: <68729.c535915042@nixpkgs.nixlore.dev>
In-Reply-To: <68729@nixpkgs.nixlore.dev>
References: <68729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68729#issuecomment-535915042
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to move these changes to release branch 19.09 as well? I'm affected by https://github.com/NixOS/nixpkgs/issues/60651 but for now when I manually enable the pantheon gtk's greater for lightdm (I'm using xfce as DE), I get a warning:

    trace: warning: The Pantheon greeter is suboptimal in NixOS and can possibly put you in
    a situation where you cannot start a session when switching desktopManagers.

Thanks!

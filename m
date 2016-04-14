From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add gnome shell extensions
Date: Thu, 14 Apr 2016 13:43:36 +0000
Message-ID: <14679.c209948846@nixpkgs.nixlore.dev>
In-Reply-To: <14679@nixpkgs.nixlore.dev>
References: <14679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14679#issuecomment-209948846
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, there is already a `gnome3.gnome-shell-extensions`, which is a derivation for the built-in official extensions. In order to make the difference between that and `gnome3.shellExtensions` more clear, how about putting these under `gnome3.unofficialShellExtensions` or `gnome3.extraShellExtensions` or `gnome3.moreShellExtensions`?

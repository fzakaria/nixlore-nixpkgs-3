From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding a systemd user service for Emacs in NixOS
Date: Mon, 20 Jun 2016 10:45:48 +0000
Message-ID: <15807.c227109527@nixpkgs.nixlore.dev>
In-Reply-To: <15807@nixpkgs.nixlore.dev>
References: <15807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15807#issuecomment-227109527
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't do anything special yet. I have the impression allowing that would just duplicate `emacsWithPackages` features. But I really don't know. Any opinion?

Yes, it does overlap a little. I am trying to find out if it's possible to make the configuration of emacs any simpler for newcomers. In this case, I think not.

From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding a systemd user service for Emacs in NixOS
Date: Mon, 20 Jun 2016 05:11:33 +0000
Message-ID: <15807.c227051570@nixpkgs.nixlore.dev>
In-Reply-To: <15807@nixpkgs.nixlore.dev>
References: <15807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15807#issuecomment-227051570
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see PR #16356. 

@rvl thanks for your feedback. 

> Would there be a configuration option for the list of Melpa packages, or would this be handled using `emacsWithPackages` and the `services.emacs.package` option?

I didn't do anything special yet. I have the impression allowing that would just duplicate `emacsWithPackages` features. But I really don't know. Any opinion?

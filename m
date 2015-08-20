From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Nightly 40.0.2 segmentation errors
Date: Thu, 20 Aug 2015 17:52:04 +0000
Message-ID: <9368.c133097091@nixpkgs.nixlore.dev>
In-Reply-To: <9368@nixpkgs.nixlore.dev>
References: <9368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9368#issuecomment-133097091
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MarkusWotringer , I suggest that you disable your downloadhelper addon.

See https://blog.mozilla.org/addons/2012/09/12/what-does-cant-access-dead-object-mean/

> Is there any way to downgrade Firefox on 15.08pre67291.42ea0d3 (Dingo)?

Yes, you can rollback, or install a specific version which is already in your nix store, or download one from hydra:

http://hydra.nixos.org/job/nixpkgs/trunk/firefox.x86_64-linux

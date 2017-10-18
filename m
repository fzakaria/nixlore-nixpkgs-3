From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver: assert that either desktop- or window manager is not "none"
Date: Wed, 18 Oct 2017 21:23:23 +0000
Message-ID: <30517.c337732059@nixpkgs.nixlore.dev>
In-Reply-To: <30517@nixpkgs.nixlore.dev>
References: <30517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30517#issuecomment-337732059
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using Home Manager to manage my X session. It mainly uses systemd user services started from [~/.xsession](https://github.com/rycee/home-manager/blob/2ff8c12bf96b40c2639057f2a89ec12aad369fe0/modules/xsession.nix#L142-L174).

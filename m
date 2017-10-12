From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't overrideDerivation on systemd
Date: Thu, 12 Oct 2017 19:09:09 +0000
Message-ID: <30353.c336236339@nixpkgs.nixlore.dev>
In-Reply-To: <30353@nixpkgs.nixlore.dev>
References: <30353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30353#issuecomment-336236339
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `pkgs.systemd.overrideAttrs` resulted in the same problem.

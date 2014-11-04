From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] KDevelop: Add some propagatedUserEnvPkgs dependencies.
Date: Tue, 04 Nov 2014 09:44:47 +0000
Message-ID: <4737.c61615261@nixpkgs.nixlore.dev>
In-Reply-To: <4737@nixpkgs.nixlore.dev>
References: <4737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4737#issuecomment-61615261
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this necessary? All these packages are already added to the system path in `modules/services/x11/desktop-managers/kde4.nix`.

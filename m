From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Sun, 26 Oct 2025 18:35:14 +0000
Message-ID: <9415.c3448761922@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-3448761922
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a followup, I have now opened a [Home Manager PR](https://github.com/nix-community/home-manager/pull/8057). It helps ensure that the drivers at `/run/opengl-drivers` are kept up to date. I would really appreciate it if HM users have some time to try it out and report if it covers their use cases.

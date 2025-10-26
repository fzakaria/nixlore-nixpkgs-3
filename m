From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Solve the libGL ABI problem
Date: Sun, 26 Oct 2025 18:34:55 +0000
Message-ID: <31189.c3448761712@nixpkgs.nixlore.dev>
In-Reply-To: <31189@nixpkgs.nixlore.dev>
References: <31189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31189#issuecomment-3448761712
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a followup, I have now opened a [Home Manager PR](https://github.com/nix-community/home-manager/pull/8057). It helps ensure that the drivers at `/run/opengl-drivers` are kept up to date. I would really appreciate it if HM users have some time to try it out and report if it covers their use cases.

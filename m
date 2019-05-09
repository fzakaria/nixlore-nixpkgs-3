From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack-qt: use gcc
Date: Thu, 09 May 2019 23:46:41 +0000
Message-ID: <61113.c491105457@nixpkgs.nixlore.dev>
In-Reply-To: <61113@nixpkgs.nixlore.dev>
References: <61113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61113#issuecomment-491105457
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me on NixOS, but it's a noop there since stdenv is using gcc anyway.

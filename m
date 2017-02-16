From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mask `hostname`, `whoami` and `date` in builds
Date: Thu, 16 Feb 2017 15:15:25 +0000
Message-ID: <22849.c280358239@nixpkgs.nixlore.dev>
In-Reply-To: <22849@nixpkgs.nixlore.dev>
References: <22849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22849#issuecomment-280358239
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking through Nix's source code we already use `CLONE_NEWUTS` -- nice!

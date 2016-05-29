From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.runCommand: passAsFile (buildCommand can be very long)
Date: Sun, 29 May 2016 22:01:21 +0000
Message-ID: <15803.c222385339@nixpkgs.nixlore.dev>
In-Reply-To: <15803@nixpkgs.nixlore.dev>
References: <15803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15803#issuecomment-222385339
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I did similar work for buildEnv: I used a [somewhat arbitrary limit](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/buildenv/default.nix#L65) there to achieve two points: hopefully better performance and (more important) no mass rebuild.

From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vs bashInteractive not discoverable
Date: Tue, 21 Apr 2020 10:49:36 +0000
Message-ID: <59209.c617103619@nixpkgs.nixlore.dev>
In-Reply-To: <59209@nixpkgs.nixlore.dev>
References: <59209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59209#issuecomment-617103619
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this continues to be relevant. Lorri loads an environment from a nix-shell mkShell, and that somehow ends up using bash instead of bashInteractive. I didn't have much trouble because I know this is a recurring problem, but other people don't.

From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS option defaults referring to store paths should display in manual
Date: Fri, 25 Sep 2015 18:18:47 +0000
Message-ID: <10039.c143312978@nixpkgs.nixlore.dev>
In-Reply-To: <10039@nixpkgs.nixlore.dev>
References: <10039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10039#issuecomment-143312978
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat removing the `/nix/store/hash-` would only remove one of the issues, which is that the manual contains references, but this does not solve the problem which is that the manual is rebuilt when you generate your configuration.

The `sanitizeDrv` sounds like an interesting idea, except that you probably expect to have a string input for the documentation.

@Mathnerd314 This sounds like a good idea! Are you interested in taking this issue?

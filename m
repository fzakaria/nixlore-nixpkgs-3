From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Emacs configuration
Date: Thu, 23 Jun 2016 06:55:42 +0000
Message-ID: <13217.c227965605@nixpkgs.nixlore.dev>
In-Reply-To: <13217@nixpkgs.nixlore.dev>
References: <13217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13217#issuecomment-227965605
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your proposal. I thought we could structure it with more titles and subtitles. What do you think? Here is a proposal:
1. Installing Emacs
   1. Introduction
      - the different releases of Emacs
      - adding packages to Emacs
   2. Installing system-wide (on nixos only)
   3. Installing for a particular user
   4. Advanced configuration
      - mixing stable and unstable packages
      - playing around with the Emacs compilation flags
2. Running Emacs as a service (on nixos only)
   1. Enabling the service
   2. Starting the client
   3. Configuring the `EDITOR` variable
3. Configuring Emacs
   1. The `nix-mode`
   2. Accessing man pages

I would not talk about the old packaging system nor about installing packages system wide.

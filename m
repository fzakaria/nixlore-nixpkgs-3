From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: Disable VirtualBox guest modules.
Date: Fri, 10 May 2019 13:20:19 +0000
Message-ID: <60938.r236099548@nixpkgs.nixlore.dev>
In-Reply-To: <60938@nixpkgs.nixlore.dev>
References: <60938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60938#pullrequestreview-236099548
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I guess that's fine, given `options.virtualisation.virtualbox.guest.enable = true` is what's setting `boot.extraModulePackages = [ kernel.virtualboxGuestAdditions ];`, and we can expect people to set this when trying to use virtualbox-specific guest features.

Reviewed-by: flokli <flokli@users.noreply.github.com>

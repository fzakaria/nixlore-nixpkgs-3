From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clear reproduction of Qt versions mismatch causing plasma failure
Date: Thu, 31 Jan 2019 06:42:24 +0000
Message-ID: <47552.c459234240@nixpkgs.nixlore.dev>
In-Reply-To: <47552@nixpkgs.nixlore.dev>
References: <47552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47552#issuecomment-459234240
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi, followed your steps and it went down exactly as you described - I saw a message `The option `virtualisation.memorySize' defined in `/home/ben/repro-kde-plugins/configuration.nix' does not exist` but it didn't seem to affect the build.

From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: do not recursively remove all directories in the path
Date: Sat, 11 Mar 2017 15:50:24 +0000
Message-ID: <23661.c285876502@nixpkgs.nixlore.dev>
In-Reply-To: <23661@nixpkgs.nixlore.dev>
References: <23661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23661#issuecomment-285876502
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then I guess it depends how unstable nixos-unstable is supposed to be, I don't have a strong opinion on whether `enable` should default to `cfg.params != {}` or to `false`, being still quite new to nixos, so let's let @joachifm pick whichever he thinks best :)

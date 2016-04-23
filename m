From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild will not switch to new configuration (possibly gummiboot-related)
Date: Sat, 23 Apr 2016 12:01:59 +0000
Message-ID: <14902.c213727834@nixpkgs.nixlore.dev>
In-Reply-To: <14902@nixpkgs.nixlore.dev>
References: <14902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14902#issuecomment-213727834
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW we do seem to have UEFI boot tests which do seem to work (well pretty much every test is now broken due to dbus upgrade):  http://hydra.nixos.org/build/34909292, though they aren't marked as release-critical.

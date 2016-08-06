From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus input methods having no effect in GTK2
Date: Sat, 06 Aug 2016 21:10:52 +0000
Message-ID: <11558.c238048879@nixpkgs.nixlore.dev>
In-Reply-To: <11558@nixpkgs.nixlore.dev>
References: <11558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11558#issuecomment-238048879
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw that one too, but chose to comment here because yes, not using Gnome, and also `nixos-option i18n.inputMethod.package` comes back empty for me.  The IBus binaries in my path are from `ibus-with-plugins` (though I don't know if that's a sufficient condition).

This same configuration works fully for me on Gentoo, but I haven't had it working fully on NixOS.

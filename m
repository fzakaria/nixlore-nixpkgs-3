From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JRE font letter missing problem on linux (not nixos)
Date: Mon, 13 Feb 2017 22:01:02 +0000
Message-ID: <22719.c279536923@nixpkgs.nixlore.dev>
In-Reply-To: <22719@nixpkgs.nixlore.dev>
References: <22719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22719#issuecomment-279536923
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I do `_JAVA_OPTIONS='-Dawt.useSystemAAFontSettings=lcd' jre-jre/bin/policytool` I get the problematic font rendering, but `_JAVA_OPTIONS='-Dawt.useSystemAAFontSettings=off' jre-jre/bin/policytool` or `_JAVA_OPTIONS='-Dawt.useSystemAAFontSettings=on' jre-jre/bin/policytool` fixes the issue for me.

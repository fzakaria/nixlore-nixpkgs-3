From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Put-window gnome extension
Date: Tue, 24 Dec 2019 19:18:10 +0000
Message-ID: <75889.c568793318@nixpkgs.nixlore.dev>
In-Reply-To: <75889@nixpkgs.nixlore.dev>
References: <75889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75889#issuecomment-568793318
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like missing gsettings schemas. Likely, something akin to this will be required

https://github.com/NixOS/nixpkgs/pull/47059/files#diff-324b5d9c71144c09cf2d214cc212cfa0R38-R41
https://github.com/NixOS/nixpkgs/pull/47059/files#diff-4e3c1069d7aacca02b287c115fc268dcR18-R22

in https://github.com/negesti/gnome-shell-extensions-negesti/blob/7cf7737e46f3158db13216e29e6a02b85952169f/utils.js#L93-L98

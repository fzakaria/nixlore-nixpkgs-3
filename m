From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Horizontal lines displayed in Konsole
Date: Fri, 19 Jan 2018 14:17:37 +0000
Message-ID: <32889.c358977802@nixpkgs.nixlore.dev>
In-Reply-To: <32889@nixpkgs.nixlore.dev>
References: <32889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32889#issuecomment-358977802
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to reproduce this later tonight (not at a NixOS system right now), but this may just be a konsole issue.

It looks like the following bugs may be related and this may simply be an issue with how konsole handles scaling.

https://unix.stackexchange.com/questions/414836/ugly-horizontal-lines-displayed-in-text-not-part-of-document
https://bugs.kde.org/show_bug.cgi?id=373232

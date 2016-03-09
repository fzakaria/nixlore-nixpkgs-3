From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fatal error: 'CoreFoundation/CFAttributedString.h' file not found
Date: Wed, 09 Mar 2016 12:40:15 +0000
Message-ID: <13778.c194279268@nixpkgs.nixlore.dev>
In-Reply-To: <13778@nixpkgs.nixlore.dev>
References: <13778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13778#issuecomment-194279268
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we'll need to switch from using the CF (light) up on opensource.apple.com to the CF from [here](https://github.com/apple/swift-corelibs-foundation/blob/master/CoreFoundation/String.subproj/CFAttributedString.c), which seems to have the additional stuff.

cc @pikajude who's also interested in this sort of stuff.

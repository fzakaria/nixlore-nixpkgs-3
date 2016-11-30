From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fatal error: 'CoreFoundation/CFAttributedString.h' file not found
Date: Wed, 30 Nov 2016 09:07:34 +0000
Message-ID: <13778.c263820425@nixpkgs.nixlore.dev>
In-Reply-To: <13778@nixpkgs.nixlore.dev>
References: <13778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13778#issuecomment-263820425
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, the "-ObjC" is specific to my pygtk issue I assume. It's the position of the framework within the list of arguments which seems to matter.

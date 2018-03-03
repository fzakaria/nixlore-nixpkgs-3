From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retroarch: 1.6.0 -> 1.7.1
Date: Sat, 03 Mar 2018 08:26:07 +0000
Message-ID: <36237.c370130263@nixpkgs.nixlore.dev>
In-Reply-To: <36237@nixpkgs.nixlore.dev>
References: <36237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36237#issuecomment-370130263
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 where can we get `#import <objc/NSObject.h>` from usually?

Would we need `++ stdenv.lib.optional stdenv.isDarwin darwin.libobjc;`?

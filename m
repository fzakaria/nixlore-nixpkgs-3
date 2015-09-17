From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jitsi: patch RPATHs for missing libraries
Date: Thu, 17 Sep 2015 20:06:15 +0000
Message-ID: <9785.c141211142@nixpkgs.nixlore.dev>
In-Reply-To: <9785@nixpkgs.nixlore.dev>
References: <9785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9785#issuecomment-141211142
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 80b26e4079. I still don't understand why evaluation of such parts of packages is attempted on platforms not supported by the packages; I've seen only such work-arounds so far.

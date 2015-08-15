From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd service sometimes fail immediately after system update
Date: Sat, 15 Aug 2015 21:26:07 +0000
Message-ID: <9266.c131449235@nixpkgs.nixlore.dev>
In-Reply-To: <9266@nixpkgs.nixlore.dev>
References: <9266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9266#issuecomment-131449235
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible that libvirtd requires some additional time for cleaning up after `stop`, hence not even your manual `restart` worked because it was too fast. That's just supposition though.

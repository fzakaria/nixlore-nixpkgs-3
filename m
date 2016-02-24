From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
Date: Wed, 24 Feb 2016 13:44:12 +0000
Message-ID: <11970.c188260287@nixpkgs.nixlore.dev>
In-Reply-To: <11970@nixpkgs.nixlore.dev>
References: <11970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11970#issuecomment-188260287
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm Pulse seems to break a lot when it is updated, so it’s probably an unrelated transient error.

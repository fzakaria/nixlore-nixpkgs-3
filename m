From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build OVA image; failed attempt to change modification time.
Date: Thu, 29 Mar 2018 12:29:49 +0000
Message-ID: <37923.c377219850@nixpkgs.nixlore.dev>
In-Reply-To: <37923@nixpkgs.nixlore.dev>
References: <37923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37923#issuecomment-377219850
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I should have mentioned: Not having `python36Packages.msgpack` in the closure leads to a successfull build.

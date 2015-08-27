From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack2: update from b5bceb to 460063
Date: Thu, 27 Aug 2015 07:32:58 +0000
Message-ID: <9467.c135321119@nixpkgs.nixlore.dev>
In-Reply-To: <9467@nixpkgs.nixlore.dev>
References: <9467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9467#issuecomment-135321119
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andrewrk this does look like a nice improvement, but personally I'd rather wait for the next release. Does it fix any particular issue for you at the moment?

Yes. This [commit](https://github.com/andrewrk/libsoundio/commit/6032b831803c9923bb7f95cd70231d2f1bbf14ab) modifies the project I am working on to be compliant against jack1 and the official JACK specification. However it causes my project to fail to build from source when compiling against jack2Full. This nixpkgs update allows me to compile my project against jack1, jack2, and be compliant with the spec, all at the same time.

Furthermore, the previous version of the package was not an official release so I see no reason to prefer one arbitrary SHA1 over another.

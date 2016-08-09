From: "lfam" <lfam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.nginx.config not working as described
Date: Tue, 09 Aug 2016 16:00:29 +0000
Message-ID: <17604.c238600693@nixpkgs.nixlore.dev>
In-Reply-To: <17604@nixpkgs.nixlore.dev>
References: <17604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17604#issuecomment-238600693
X-GitHub-Login: lfam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are probably referring to the change from #15862, which on the whole seems like a good idea to me. I assume someone will add an nginx section to the release notes for next release.

Having a declarative abstraction over 3rd party software configuration is a great idea but, in general, I think there needs to be an "escape hatch" for users who want to use the 3rd party upstream's configuration format.

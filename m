From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular now extremely slow at rendering EPUB documents
Date: Sat, 09 Apr 2016 07:53:11 +0000
Message-ID: <9644.c207737622@nixpkgs.nixlore.dev>
In-Reply-To: <9644@nixpkgs.nixlore.dev>
References: <9644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9644#issuecomment-207737622
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have rebuilded okular from Fedora 20 okular-14.12.3 and downgraded qt-4 to 4.8.6 from 4.8.7. Opening of epubs is still too slow, but a bit faster: 17 seconds vs. 22 seconds. So, may be there are more than one regression causes the slowdown? Unfortunately the experiment is not clean enough: my system got some updates after previous attempt.

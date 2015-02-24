From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Libvirt security updates
Date: Tue, 24 Feb 2015 16:46:48 +0000
Message-ID: <6542.c75793717@nixpkgs.nixlore.dev>
In-Reply-To: <6542@nixpkgs.nixlore.dev>
References: <6542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6542#issuecomment-75793717
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the changelog[1] between 1.2.9 and 1.2.12, although it is very long and I couldn't read all, the entries under "new features" are very few. And they don't mention any backwards compatibility issues (in the changelog at least). The other sections in the changelog are "security", "documentation", "improvements", "bug fixes". So, it seems safe enough to go to 1.2.12, IMHO.

But then again, why did they make 1.2.9.2, if 1.2.12 seems so safe? :-)

Btw, for backporting commits, Eelco prefers "cherry-pick -x" (which I completely understand). (I can do that myself, it's just FYI.)

1: http://libvirt.org/news.html

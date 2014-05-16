From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkpasswd: Update to 5.1.2
Date: Fri, 16 May 2014 03:47:57 +0000
Message-ID: <2653.c43293594@nixpkgs.nixlore.dev>
In-Reply-To: <2653@nixpkgs.nixlore.dev>
References: <2653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2653#issuecomment-43293594
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a question. If you update this, and I'm still using an old NixOS image. Would I be updating the channels prior to running nixos-install?

I'd like clarification on this as well. The immediate goal was to update the version for the next ISO; I don't know how to update the channel from the CD during install. If someone else can weigh in, that would be grand; in the meantime, I'll see if I can figure out the answer to that question.

> This is the new SHA256 key for whois_5.1.1, @cstrahan please update your pull request:

D'oh! I was up until 4 a.m. last night fixing a cascade of bugs in my every day development tools, and when I got to this, I bumped the number, filed a PR and promptly passed out on the couch. Total lack of due diligence on my part. I've updated the SHA, and I'm about to build the package...

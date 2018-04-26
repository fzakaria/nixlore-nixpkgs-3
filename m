From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-image: remove qemu-220
Date: Thu, 26 Apr 2018 08:14:13 +0000
Message-ID: <25661.c384553405@nixpkgs.nixlore.dev>
In-Reply-To: <25661@nixpkgs.nixlore.dev>
References: <25661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25661#issuecomment-384553405
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per this comment, https://bugs.launchpad.net/qemu/+bug/1490611/comments/39, you need to add `force_size` to the options.

I'm working on some other Azure changes, including this. I'll send some PRs if it all works out. Apologies for not being more detailed in the Issue that triggered this...

edit: Also, for apparently not reading the thread very well. @fadenb Did you happen to try with both force_size and fixed? That's what the qemu-img maintainers tested as working.

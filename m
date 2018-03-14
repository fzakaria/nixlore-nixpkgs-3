From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsemanage: fix build w/gcc7
Date: Wed, 14 Mar 2018 06:27:55 +0000
Message-ID: <36936.c372918148@nixpkgs.nixlore.dev>
In-Reply-To: <36936@nixpkgs.nixlore.dev>
References: <36936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36936#issuecomment-372918148
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! :+1:

Have you considered updating our selinux libraries instead? The upstream repository seems to be very active (https://github.com/SELinuxProject/selinux). Our libs/tools from them are still at version 2.4 the current upstream release seems to be 2.7. Upgrading those might also fix the GCC issues (amongst other bugs, new features, …).

Two commits I was able to find just now:

- https://github.com/SELinuxProject/selinux/commit/f60244365c3da29f1fa1d1a2433287de36c252f8#diff-458c680a86aedb24a06a0a8caa9c60ef
- https://github.com/SELinuxProject/selinux/commit/e41ae676c253760621e81bc9745e8ecf8175f085#diff-458c680a86aedb24a06a0a8caa9c60ef

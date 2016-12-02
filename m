From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sssd: init at 1.13.3
Date: Fri, 02 Dec 2016 13:37:00 +0000
Message-ID: <14697.c264455288@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697#issuecomment-264455288
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased the original changes onto `channels/nixos-16.09`, fixed all conflicts and a minor issue with libxml2's header files. Should I be creating a new pull request so we can proceed with this? The branch is located at https://github.com/e-user/nixpkgs/commits/sssd-1.13.3.

So next would be patching glibc to look for NSS modules in `/run/nss-modules/<own-unique-id>/`..?

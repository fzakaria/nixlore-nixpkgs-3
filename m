From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Patch Openssh for Roundup #15
Date: Thu, 29 Dec 2016 21:35:38 +0000
Message-ID: <21500.c269697145@nixpkgs.nixlore.dev>
In-Reply-To: <21500@nixpkgs.nixlore.dev>
References: <21500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21500#issuecomment-269697145
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just woke up, but the reason I haven't updated openssh yet is I've been waiting for updated GSSAPI patches from upstream (Debian). I ran some quick builds and I couldn't get this to build with GSSAPI enabled, hence why I hadn't made a PR. Can you get this to build with GSSAPI?

If not, we'll need to weigh leaving open CVEs w/ an old version of openssh, or breaking GSSAPI support.

I haven't looked at the systemd stuff yet.

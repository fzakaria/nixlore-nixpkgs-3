From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] New Package: Google Cloud SDK
Date: Sat, 25 Oct 2014 15:09:52 +0000
Message-ID: <4528.c60485725@nixpkgs.nixlore.dev>
In-Reply-To: <4528@nixpkgs.nixlore.dev>
References: <4528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4528#issuecomment-60485725
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is not a regression. I still have the same problem.

You probably don't use chroot builds, so network accessing during build time work. They're highly impure though.

I can't add packages that don't build in chroot.

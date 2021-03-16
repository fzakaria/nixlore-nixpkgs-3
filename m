From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch seems to hang (waiting for a password?)
Date: Tue, 16 Mar 2021 11:11:58 +0000
Message-ID: <23323.c800169058@nixpkgs.nixlore.dev>
In-Reply-To: <23323@nixpkgs.nixlore.dev>
References: <23323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23323#issuecomment-800169058
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is not closed, i guess nothing was done to fix it.

To improve the situation, we should

- investigate why there is no timeout for services to start, like 10 minutes
- document this case in a troubleshooting section with examples

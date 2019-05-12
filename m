From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nividia Drivers with Linux 5.1 are broken
Date: Sun, 12 May 2019 12:04:14 +0000
Message-ID: <61165.c491589664@nixpkgs.nixlore.dev>
In-Reply-To: <61165@nixpkgs.nixlore.dev>
References: <61165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61165#issuecomment-491589664
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to patch this, but given the amount of patching that would be needed, I think it would be better to add driver 418.74 which works fine with kernel 5.1. It is trivial to update, I updated it locally and don't see problems.

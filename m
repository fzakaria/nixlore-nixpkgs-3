From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Accept strings with Nix paths as proper shells
Date: Wed, 31 May 2017 21:39:52 +0000
Message-ID: <24786.c305325609@nixpkgs.nixlore.dev>
In-Reply-To: <24786@nixpkgs.nixlore.dev>
References: <24786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786#issuecomment-305325609
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, then it means that using shells which are not installed in system environment is a bad idea anyway! Then this PR is a bad idea as it is too -- let's close it. I'll document that shells need stable paths somewhere in comments later.

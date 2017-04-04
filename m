From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03 user $PATH doesn't have /run/wrappers/bin, sudo fails
Date: Tue, 04 Apr 2017 14:03:29 +0000
Message-ID: <24209.c291509767@nixpkgs.nixlore.dev>
In-Reply-To: <24209@nixpkgs.nixlore.dev>
References: <24209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24209#issuecomment-291509767
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doh, I just found an `export PATH` in my `.zshrc`!

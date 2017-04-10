From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Accept strings with Nix paths as proper shells
Date: Mon, 10 Apr 2017 23:01:10 +0000
Message-ID: <24786.c293103116@nixpkgs.nixlore.dev>
In-Reply-To: <24786@nixpkgs.nixlore.dev>
References: <24786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786#issuecomment-293103116
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp Ah, I get it now, `isStorePath` is `false` for files/subdirectories in Nix path -- so it works for you with `/bin` but not for me with a plain path.

I'm for option (2) -- I'll look at implementing it somewhere this week.

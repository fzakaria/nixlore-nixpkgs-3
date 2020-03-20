From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] page: init at 2.3.4
Date: Fri, 20 Mar 2020 11:02:50 +0000
Message-ID: <82949.c601642944@nixpkgs.nixlore.dev>
In-Reply-To: <82949@nixpkgs.nixlore.dev>
References: <82949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82949#issuecomment-601642944
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When running
> 
> ```
> echo test | LANG=C page
> ```
> 
> I get a spurious message:
> 
> ```
> /nix/store/kp60cyq5iig35gzp7l2pr0ilxxa4m919-bash-interactive-4.4-p23/bin/bash: warning: here-document at line 0 delimited by end-of-file (wanted `EOF')
> ```

I don't get that error from either bash or zsh...

From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Mon, 08 Aug 2016 19:17:47 +0000
Message-ID: <17460.c238346285@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-238346285
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig  could you elaborate on this idea? Do you mean to grant CAP_SYS_ADMIN via policy or to outright replace the whole namespace based sandboxing with rbac policy? Policy is probably better but the suid stub requires less effort ... either way, I don't think it has to be either/or (depending on what you're thinking of).

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KGpg: gpg2 is not set as default. Results in Error
Date: Fri, 28 Apr 2017 13:19:16 +0000
Message-ID: <25286.c297995498@nixpkgs.nixlore.dev>
In-Reply-To: <25286@nixpkgs.nixlore.dev>
References: <25286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25286#issuecomment-297995498
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So adding gnupg1 (gnupg1compat) as dependency for kgpg would resolve this issue by default.

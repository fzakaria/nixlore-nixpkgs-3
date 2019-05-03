From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway 1.1 and swaybg
Date: Fri, 03 May 2019 16:27:33 +0000
Message-ID: <60434.c489157379@nixpkgs.nixlore.dev>
In-Reply-To: <60434@nixpkgs.nixlore.dev>
References: <60434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60434#issuecomment-489157379
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couldn't it be set up so that only the wrapper needs to be rebuild and not the unwrapped sway package

Ah, yes, that would be possible (and I probably should've clarified that I only meant using `wrapProgram` instead of a real wrapper, i.e. another derivation).

From: "sjfloat" <sjfloat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmt: init at 1.17
Date: Mon, 16 Mar 2020 18:00:32 +0000
Message-ID: <82683.c599680892@nixpkgs.nixlore.dev>
In-Reply-To: <82683@nixpkgs.nixlore.dev>
References: <82683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82683#issuecomment-599680892
X-GitHub-Login: sjfloat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there supposed to be headers? all that's exported is a .so
> 
> ```
> $ tree ./results/cmt
> ./results/cmt
> └── lib
>     └── ladspa
>         └── cmt.so
> ```

Excellent question! But no, these are plugins. Nothing is built against them.

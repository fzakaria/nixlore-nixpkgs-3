From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Tue, 22 Dec 2026 03:15:36 +0000
Message-ID: <535735.c7935453206@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-7935453206
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've [submitted the glibc patch upstream](https://patchwork.sourceware.org/project/glibc/patch/CAMvcdZQBgLfWvUXfP5g3ter54yKR8K5StbfL_G-MpKh83fQ1rQ@mail.gmail.com/), will report back if any progress is made.
> 
> I see it's been rejected. What are you going do now?

there was a discussion on that thread about [an alternative approach](https://patchwork.sourceware.org/project/glibc/patch/CAMvcdZQBgLfWvUXfP5g3ter54yKR8K5StbfL_G-MpKh83fQ1rQ@mail.gmail.com/#247344). domen [requested that be submitted to libc-alpha](https://patchwork.sourceware.org/project/glibc/patch/CAMvcdZQBgLfWvUXfP5g3ter54yKR8K5StbfL_G-MpKh83fQ1rQ@mail.gmail.com/#250022) but i don't know if it was and given how generally user-hostile patchwork is i can't particularly be bothered to check.

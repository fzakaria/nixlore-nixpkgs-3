From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staruml: unable to load old files, broken devtools, locale warnings
Date: Fri, 25 May 2018 09:23:15 +0000
Message-ID: <40585.c391995362@nixpkgs.nixlore.dev>
In-Reply-To: <40585@nixpkgs.nixlore.dev>
References: <40585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40585#issuecomment-391995362
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking of this btw *"Only a single copy of an executable object file shall be brought into the address space, even if dlopen() is invoked multiple times in reference to the executable object file, and even if different pathnames are used to reference the executable object file.".*

I guess different OS:es can implement dlopen in different ways but I interpret it as if this does mean that you can't really have two different libc versions loaded into the same process.

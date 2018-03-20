From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: Strip bonus libraries
Date: Tue, 20 Mar 2018 18:15:23 +0000
Message-ID: <37056.c374703013@nixpkgs.nixlore.dev>
In-Reply-To: <37056@nixpkgs.nixlore.dev>
References: <37056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37056#issuecomment-374703013
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Is there a definitive list of these bonus libraries in Glibc? I just wonder if there could be a few other unusual libraries that might come up.

Related to this, I just found this link of "bonus libraries" in libSystem, which is the libc used in Nixpkgs/Darwin world:

https://docstore.mik.ua/orelly/unix3/mac/ch05_02.htm

I don't know if any of those aren't in Glibc?

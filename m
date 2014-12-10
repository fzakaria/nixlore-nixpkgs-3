From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernate resume no longer works
Date: Wed, 10 Dec 2014 09:30:05 +0000
Message-ID: <5219.c66424884@nixpkgs.nixlore.dev>
In-Reply-To: <5219@nixpkgs.nixlore.dev>
References: <5219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5219#issuecomment-66424884
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I still reproduce on current 14.12 f8047b48a1. The linked bugs seem to focus on recent changes of partitions, which is not my case (I didn't change my config). I'll try to dig deeper again.

An idle question: are we sure that echoing partition _device name_ 
instead of major:minor (in decimal - as written in most of the swsusp
documentation and as we did before some refactoring) can ever be made to
work? I looked at the script, but I haven't prepared a convenient test 
VM yet.

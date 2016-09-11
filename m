From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Some games use Mono
Date: Sun, 11 Sep 2016 16:16:37 +0000
Message-ID: <18514.c246188623@nixpkgs.nixlore.dev>
In-Reply-To: <18514@nixpkgs.nixlore.dev>
References: <18514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18514#issuecomment-246188623
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd expect that as a virtual machine, it should shield the running stuff from most platforms differences such as 32/64-bit distinction.

> Consider a .NET application that is 100% type safe code. In this scenario it is possible to take your .NET executable that you run on your 32-bit machine and move it to the 64-bit system and have it run successfully. [(source link)](https://msdn.microsoft.com/en-us/library/ms973190.aspx)

So, if they do no P/invoke etc... it might be enough to have 64-bit version only (the native bitness, to be more precise).

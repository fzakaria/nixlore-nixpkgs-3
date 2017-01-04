From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv chroot, openjdk, statically-linked libraries in .so's, clang, and the procedure linkage table
Date: Wed, 04 Jan 2017 12:47:10 +0000
Message-ID: <21606.c270362877@nixpkgs.nixlore.dev>
In-Reply-To: <21606@nixpkgs.nixlore.dev>
References: <21606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21606#issuecomment-270362877
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a bug, rather it's a design choice (treat static and dynamic libraries as evenly as possible). That can be very evil however as we can see, especially in presence of inlining. That is, again, if the theory is correct. 
-- 
Nikolay.

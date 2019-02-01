From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VM tests broken with 4.14 kernel on host
Date: Fri, 01 Feb 2019 16:28:47 +0000
Message-ID: <54876.c459781227@nixpkgs.nixlore.dev>
In-Reply-To: <54876@nixpkgs.nixlore.dev>
References: <54876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54876#issuecomment-459781227
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been struggling with the exact same problem on a 1920X Threadripper. I was at my wit's end, honestly. The errors are at least amusing: http://ix.io/1zqh

I can confirm that updating to 4.19 fixes it. The weekend is coming up, so I'll also try to make a test for this, but I have some doubts that a recursive VM test will demonstrate the same problem.

(However, the ZFS tests still don't work. I'm not sure if that's the same bug or a different one.)

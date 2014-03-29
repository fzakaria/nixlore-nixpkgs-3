From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm fails to start the greeter
Date: Sat, 29 Mar 2014 18:30:16 +0000
Message-ID: <2065.c39004311@nixpkgs.nixlore.dev>
In-Reply-To: <2065@nixpkgs.nixlore.dev>
References: <2065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2065#issuecomment-39004311
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run into the same some time ago, I got forced to use slim since then. (And kdm also fails for me now.)

IIRC it was complaining about not being able to access .Xauthority, but even deleting the lightdm directory in /var (I think it was there) didn't help. Some similar message was for kdm.

The worst thing is that rolling back doesn't help at all, so I was working for hours to get over it. Then I forgot to report it, but I don't have a clue where's the problem anyway...

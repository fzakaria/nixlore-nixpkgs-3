From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox cannot access OpenGL with Nvidia Drivers as Normal User
Date: Fri, 17 Feb 2017 08:43:47 +0000
Message-ID: <22760.c280589840@nixpkgs.nixlore.dev>
In-Reply-To: <22760@nixpkgs.nixlore.dev>
References: <22760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22760#issuecomment-280589840
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cmason37 Could you run `strace -e trace=file VirtualBox 2>trace.log` and upload the result somewhere?

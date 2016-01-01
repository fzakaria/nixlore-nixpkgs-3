From: "VShell" <VShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Re-organise firefox
Date: Fri, 01 Jan 2016 22:04:50 +0000
Message-ID: <12065.c168340719@nixpkgs.nixlore.dev>
In-Reply-To: <12065@nixpkgs.nixlore.dev>
References: <12065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12065#issuecomment-168340719
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I was considering that, but went with top-level attributes just in case there's something I'm missing. If nobody can think of a reason to keep them as top-level attributes, I'd be happy with `firefox.unwrapped`.

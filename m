From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running NixOS inside Docker
Date: Fri, 27 Jun 2014 10:17:41 +0000
Message-ID: <2878.c47328475@nixpkgs.nixlore.dev>
In-Reply-To: <2878@nixpkgs.nixlore.dev>
References: <2878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2878#issuecomment-47328475
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! They look innocent enough. Why doesn't shell work? Not that it's
needed I think...

On Fri, Jun 27, 2014 at 11:28 AM, Jaka Hudoklin notifications@github.com
wrote:

> Okay to make this happen these 3 commits should be merged: #3106
> https://github.com/NixOS/nixpkgs/pull/3106 #3105
> https://github.com/NixOS/nixpkgs/pull/3105 #3104
> https://github.com/NixOS/nixpkgs/pull/3104 With these 3 commits systemd
> gets started in container with required services, except shell does not
> work(and will be probably impossible to fix), but you can ssh. Then i will
> write build script for docker base image.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/2878#issuecomment-47324497.

From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Tue, 25 Feb 2020 11:11:16 +0000
Message-ID: <80379.c590814699@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-590814699
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 02:54 25.02.20, Vladimír Čunát wrote:
> IIRC our Firefox is doomed for the regular i686 build, as some build
> steps will probably never fit into 4G address space anymore.  I don't
> expect there will be enough motivation to somehow solve this in
> nixpkgs; perhaps we should just mark that variant as broken.

Agreed. They have been very unreliable for the last few years and there
is really no hope left that they can be compiled on i686 (without
significant investment).

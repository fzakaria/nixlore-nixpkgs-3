From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-mysqld-instances
Date: Thu, 15 Jan 2015 22:38:40 +0000
Message-ID: <5542.c70176200@nixpkgs.nixlore.dev>
In-Reply-To: <5542@nixpkgs.nixlore.dev>
References: <5542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5542#issuecomment-70176200
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will handle everything in service abstraction layer i'm working on.
Resource tracking is alrerady implemented. I've not yet decide how to
implement support for multiple services in simple way, but will figure out,
i am open for ideas.
On Jan 15, 2015 9:57 PM, "Marc Weber" notifications@github.com wrote:

> This update implements .instances as supported by pierron, me, Eelco. Now
> that I understood that there is a use case for mysql.systemPackage I
> dropped the idea of using the shorter services.mysqls.name version.
> 
> This also introduces resource tracking so that two mysql instances don't
> use same port or socket by accident.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5542#issuecomment-70160119.

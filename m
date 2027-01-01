From: "mattrobenolt" <mattrobenolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jinja2-cli: add jonasfranke to maintainers
Date: Fri, 01 Jan 2027 03:31:25 +0000
Message-ID: <599798.c8272145925@nixpkgs.nixlore.dev>
In-Reply-To: <599798@nixpkgs.nixlore.dev>
References: <599798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599798#issuecomment-8272145925
X-GitHub-Login: mattrobenolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 👋 jinja2-cli maintainer here, I am avid nix user myself, and happy to help if there's anything in upstream to make packaging and maintaining easier!
> 
> [@mattrobenolt](https://github.com/mattrobenolt) 👋 thanks for offering, we currently need to patch the uv_build version to allow the version available in nixpkgs. I'd also be more than happy to add you as a maintainer of the package, if you're interested.

I'd be happy to! I have pushed a fix and a new tag

https://github.com/mattrobenolt/jinja2-cli/commit/b0c1d0433d6e5793ceac5af2b9c8da3462c62c76

this should loosen up the constraint enough you don't need to patch anything.

And new v1.1.1 tag includes this: https://github.com/mattrobenolt/jinja2-cli/releases/tag/v1.1.1

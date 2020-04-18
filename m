From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdegraphics-thumbnailers: Add patch for thumbnail.so hang.
Date: Sat, 18 Apr 2020 17:43:50 +0000
Message-ID: <85494.c615910540@nixpkgs.nixlore.dev>
In-Reply-To: <85494@nixpkgs.nixlore.dev>
References: <85494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85494#issuecomment-615910540
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is a pretty annoying bug so I think that a patch is appropriate as is backporting to 19.09. Tested on release-19.09 but it surely works in master because of the same kdegraphics-thumbnailers version.
> 
> Could we do 20.03 also?

Ah I wrote wrong, I'm using this on top of 20.03, in any case I think it should be backported to both.

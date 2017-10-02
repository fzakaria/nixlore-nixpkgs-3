From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gogs: Wrapper causes symlinks to be created all over the place
Date: Mon, 02 Oct 2017 06:33:25 +0000
Message-ID: <27866.c333451089@nixpkgs.nixlore.dev>
In-Reply-To: <27866@nixpkgs.nixlore.dev>
References: <27866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27866#issuecomment-333451089
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is also an additional problem with upgrading gogs: for every git repository there is a hooks directory that hard codes the gogs directory. One needs to manually rewrite these hooks using the admin panel. I'm not sure if we should fix that by updating the hashes ourselves using the wrapper script. Hopefully a command line option for all those admin actions will become available in the future.

**Edit:** 
Sorry for the noise. I just realized that I already mentioned this in my initial post.

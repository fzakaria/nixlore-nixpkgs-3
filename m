From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add node-webkit, app runtime based on Chromium and node.js
Date: Mon, 24 Mar 2014 12:29:32 +0000
Message-ID: <1507.c38438026@nixpkgs.nixlore.dev>
In-Reply-To: <1507@nixpkgs.nixlore.dev>
References: <1507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1507#issuecomment-38438026
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe i'm missing something too, and you might be able to use source from
github archive, i just didn't know how.
On Mar 24, 2014 1:26 PM, "Jaka Hudoklin" jakahudoklin@gmail.com wrote:

> Yes, dependencies are the same. Just make sure to use full source provided
> by author (
> https://s3.amazonaws.com/node-webkit/v0.8.4/node-webkit-src-v0.8.4.tar.gz)
> and not the one from github. I also tried with overriding, but it failed
> during build.
> 
> @offlinehacker https://github.com/offlinehacker: Now I'm confused about
> the "not the full one", because the dependencies listed in that ebuild file
> are almost the same as we already have for our Chromium package. And that's
> already the dependencies _without_ the bundled ones.
> 
> So I'd just base this on an override of the existing Chromium package,
> similar to how libcef is going to be built or did I miss something?
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1507#issuecomment-38436586
> .

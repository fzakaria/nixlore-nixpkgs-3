From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Gitlab and provide a NixOS module to host it
Date: Tue, 28 Oct 2014 20:42:07 +0000
Message-ID: <2745.c60827706@nixpkgs.nixlore.dev>
In-Reply-To: <2745@nixpkgs.nixlore.dev>
References: <2745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2745#issuecomment-60827706
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following version works but I'm not super happy with it:

https://github.com/teh/nixpkgs/compare/gitlab
- It's ~300MB of local gems
- I want to add more parameters, e.g. the listening port for the server
- I'm unclear on how to enable redis and postgres automatically when gitlab is enabled (or is that up to the user?) 
- The state-dir is pretty fragile
- The state-dir should be a parameter

I'll try to fix some of those then submit a PR

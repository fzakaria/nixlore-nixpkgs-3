From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP] Improving ati_unfree support
Date: Sat, 06 Sep 2014 23:41:50 +0000
Message-ID: <3989.c54732224@nixpkgs.nixlore.dev>
In-Reply-To: <3989@nixpkgs.nixlore.dev>
References: <3989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3989#issuecomment-54732224
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MarcWeber 
Yeah, it should be easy to add legacy versions (as the nvidia driver does) if that becomes necessary. 

I'm also checking with fglxrgears. "systemctl suspend" works for my setup.

@vcunat 
Thanks, I overlooked the related issues, going back to reference them. There's something I should've added to the todo list - should check all of gentoo's patches to make sure that they're necessary and that we have all the ones we should.

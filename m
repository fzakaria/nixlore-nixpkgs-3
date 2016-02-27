From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim: usable defaults
Date: Sat, 27 Feb 2016 20:34:47 +0000
Message-ID: <10233.c189718277@nixpkgs.nixlore.dev>
In-Reply-To: <10233@nixpkgs.nixlore.dev>
References: <10233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10233#issuecomment-189718277
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this is closed already, but I found that installing 'vimNox' as opposed to simply 'vim' was a bang-up-good solution to this. Looking at it's expression (in vim_configurable), it also looks like what you'd want to use if you wanted to set up a particular local compilation of vim. Hope this helps someone in the future.

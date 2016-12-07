From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs config: apply module system
Date: Wed, 07 Dec 2016 16:08:54 +0000
Message-ID: <16531.c265489603@nixpkgs.nixlore.dev>
In-Reply-To: <16531@nixpkgs.nixlore.dev>
References: <16531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16531#issuecomment-265489603
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@garbas Oh, that does seem even better than when I last looked!

@joelmo well I do want to thank you again for starting this conversation. I'm now thinking we should differentiate between 3 things:

 - nixpkgs: plain pure set of packages
 - nixuser: infrastructure for setting up a user's environment (role of today's config, dotfiles, etc), works on darwin too, relies on nixpkgs
 - nixos: infrastructure for setting up an entire system, relies on nixpkgs and nixuser

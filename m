From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fixed sbclBootstrap on darwin; added gtk-server and updated a few more packages
Date: Thu, 15 Oct 2015 21:52:26 +0000
Message-ID: <10229.c148532252@nixpkgs.nixlore.dev>
In-Reply-To: <10229@nixpkgs.nixlore.dev>
References: <10229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10229#issuecomment-148532252
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat for some reason, darwin sbcl bootstrap doesn't like the --core
arg in the wrapper, because somewhere in the sbcl darin build code there
is another --core arg added.  i'll try to figure out where and why.

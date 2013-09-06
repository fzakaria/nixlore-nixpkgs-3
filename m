From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added abook 0.6.0pre2
Date: Fri, 06 Sep 2013 04:28:15 +0000
Message-ID: <919.c23918154@nixpkgs.nixlore.dev>
In-Reply-To: <919@nixpkgs.nixlore.dev>
References: <919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/919#issuecomment-23918154
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was surprised to find that the package wasn't already in nixpkgs :) It
should be pretty easy to verify that it is working since it works pretty well
even as a stand alone "rolodex".

You can verify it through mutt by adding:

set reverse_alias
set query_command="abook --mutt-query '%s'"'
bind editor <Tab> complete-query
bind editor ^T    complete

to your .muttrc

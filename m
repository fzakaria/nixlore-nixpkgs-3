From: "mikael-andersson" <mikael-andersson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper way of creating a hook for network devices?
Date: Tue, 24 Jan 2017 07:45:48 +0000
Message-ID: <21920.c274731858@nixpkgs.nixlore.dev>
In-Reply-To: <21920@nixpkgs.nixlore.dev>
References: <21920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21920#issuecomment-274731858
X-GitHub-Login: mikael-andersson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, sorry, I still do not quite get this.

My scripts are executable and are working fine if I explicitly create symbolic links to them in the dispatcher.d folder.

I thought I could have a complete script ready to just give the path to 'source'. Do I need to define the script's source code in my configuration.nix?

When trying to do in a similar manner as the overrideNameserversScript and uses that as the value for the attribute 'source', I just get:

error: undefined variable ‘overrideTestScript’

I googled a bit but could not find how to solve this.

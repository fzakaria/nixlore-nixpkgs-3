From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vagrant error when adding images since 1.8.4
Date: Tue, 02 Aug 2016 21:14:20 +0000
Message-ID: <17300.c237046150@nixpkgs.nixlore.dev>
In-Reply-To: <17300@nixpkgs.nixlore.dev>
References: <17300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17300#issuecomment-237046150
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I manually downloaded a box and ran `bsdtar` on it with the same options Vagrant does (see [here](https://github.com/mitchellh/vagrant/blob/c6f2f3bd12ea1baf22ae6a37e1bd045b3df2b627/lib/vagrant/box_collection.rb#L119) for their usage). I got no errors. I wonder if the Ruby Subprocess is affecting this in any way.

I'm not really sure where to go from here :/

Sorry for making multiple comments in a row like this. Next time I'll do my research and chunk everything I find together in one comment :)

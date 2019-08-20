From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch-bower: 0.10 -> 0.11
Date: Tue, 20 Aug 2019 16:29:40 +0000
Message-ID: <66971.c523092434@nixpkgs.nixlore.dev>
In-Reply-To: <66971@nixpkgs.nixlore.dev>
References: <66971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66971#issuecomment-523092434
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut From the `notmuch-bower` [Readme](https://github.com/wangp/bower):

> Bower is designed such that it can be run on the local machine but call out to notmuch on a remote machine (that holds your mail) via ssh. The advantage is that you can start helper programs on the local machine (e.g. a web browser or image viewer), and add or save attachments on the local filesystem, even if your mail archive is stored on a different machine.

So I guess that usecase doesn't need a locally installed `notmuch`. In case you still think `notmuch` should be installed could you open another issue for this? The behaviour you describe has been the case for all former versions of notmuch-bower.

From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/samba: change options
Date: Sun, 07 Sep 2014 12:54:57 +0000
Message-ID: <3995.c54745880@nixpkgs.nixlore.dev>
In-Reply-To: <3995@nixpkgs.nixlore.dev>
References: <3995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3995#issuecomment-54745880
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, but I don't understand what you mean.

1) configFile is described as for "internal use to pass filepath to samba pam module". Sound's like I shouldn't touch it...?
2) configFile is a filepath, whereas configText is the text to dump into a filepath. So its not exactly the same.
3) What "setup file" do you mean? setupScript? (That doesn't make sense to me.)

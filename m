From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.09 incompatible with 18.03 ddclient configuration
Date: Sat, 27 Oct 2018 20:27:10 +0000
Message-ID: <49258.c433652674@nixpkgs.nixlore.dev>
In-Reply-To: <49258@nixpkgs.nixlore.dev>
References: <49258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49258#issuecomment-433652674
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your changes would introduce new features and go beyond what is in 18.09. 19.03 would be a good target. Due to the module system people could already use them in `master`. Even then if would be nice if you could keep it backwards compatible.

It's probably also relevant to consider whether there is an actual demand for what you are trying to do. For example, I would not be a potential user and most people would likely only use one protocol.

From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support SOCKS5 proxy for the Syncthing service
Date: Wed, 02 Mar 2016 17:47:24 +0000
Message-ID: <11738.c191346806@nixpkgs.nixlore.dev>
In-Reply-To: <11738@nixpkgs.nixlore.dev>
References: <11738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11738#issuecomment-191346806
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have restarted travis. Re: all_proxy vs proxy, as a user of the module, do I really care what environment variable is being set to achieve the desired end result? I would think most people care more about the feature than how it is implemented. Thus, proxy is a better name and I'd also suggest removing the detailed comments from the documentation, unless you're sure  it is necessary for the user to make effective use of the module.

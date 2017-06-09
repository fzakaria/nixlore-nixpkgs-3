From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc fails to start
Date: Fri, 09 Jun 2017 21:04:29 +0000
Message-ID: <26494.c307499462@nixpkgs.nixlore.dev>
In-Reply-To: <26494@nixpkgs.nixlore.dev>
References: <26494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26494#issuecomment-307499462
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need `cgmanager` and `lxcfs`, when using unprivileged containers. The configuration of lxcfs also needs to be include in your container configuration.

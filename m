From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotty: init at 0.4.0-RC1
Date: Wed, 15 Nov 2017 15:31:32 +0000
Message-ID: <31478.r76822581@nixpkgs.nixlore.dev>
In-Reply-To: <31478@nixpkgs.nixlore.dev>
References: <31478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31478#pullrequestreview-76822581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
these derivations will be built:
  /nix/store/5anb357x98zmlhbsji32ivl49kyywyd5-dotty-0.4.0-RC1.tar.gz.drv
  /nix/store/irc646li1l7mpb5gy9xs4q1nwr96dzg9-dotty-0.4.0-RC1.drv
unable to connect to ‘mac1’
unable to open SSH connection to ‘mac1’, trying other available machines...
building path(s) ‘/nix/store/4gqrvc8920jsd8f9l7lzprqaigxvh4v1-dotty-0.4.0-RC1.tar.gz’
error: a ‘x86_64-darwin’ is required to build ‘/nix/store/5anb357x98zmlhbsji32ivl49kyywyd5-dotty-0.4.0-RC1.tar.gz.drv’, but I am a ‘x86_64-linux’
```

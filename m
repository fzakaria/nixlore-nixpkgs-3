From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow to specify which package to use
Date: Sun, 20 Oct 2013 23:00:04 +0000
Message-ID: <1099.c26685239@nixpkgs.nixlore.dev>
In-Reply-To: <1099@nixpkgs.nixlore.dev>
References: <1099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1099#issuecomment-26685239
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Being able to specify which package to use for a module may be a good idea. 
For example we let users override pulseaudio like this.

Forcing users to use overrides is definitely a bad approach because we are 
losing documentation and discoverability.

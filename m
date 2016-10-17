From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pmount isn't installed with suid root
Date: Mon, 17 Oct 2016 12:50:29 +0000
Message-ID: <19617.c254198092@nixpkgs.nixlore.dev>
In-Reply-To: <19617@nixpkgs.nixlore.dev>
References: <19617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19617#issuecomment-254198092
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a hint: http://nixos.org/nixos/manual/options.html#opt-security.setuidPrograms
An example of configuration for slock: https://nixos.org/wiki/Slock

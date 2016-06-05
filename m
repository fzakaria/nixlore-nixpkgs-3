From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: System configuration
Date: Sun, 05 Jun 2016 23:06:09 +0000
Message-ID: <16000.c223843457@nixpkgs.nixlore.dev>
In-Reply-To: <16000@nixpkgs.nixlore.dev>
References: <16000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16000#issuecomment-223843457
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dvc94ch I don't mind writing shell scripts, but where can I put such homedir shell script management logic then?

Fetchhg is also again in a build output; I just want to put it in an arbitrary location on the filesystem.

This is also exactly what I asked. I didn't specifically ask for the Nix language; I asked whether there was any way to express this. Otherwise one still needs to resort to Puppet/Chef/<insert terrible tool> to do these kinds of things.

I _think_ NixOS modules can do this, myself, because otherwise https://www.infoq.com/articles/configuration-management-with-nix would not make sense; it wouldn't be a complete configuration management system.

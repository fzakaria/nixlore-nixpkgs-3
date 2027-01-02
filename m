From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sxbar: init at 1.0
Date: Sat, 02 Jan 2027 11:30:09 +0000
Message-ID: <591188.c8305815782@nixpkgs.nixlore.dev>
In-Reply-To: <591188@nixpkgs.nixlore.dev>
References: <591188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591188#issuecomment-8305815782
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A NixOS test for this would be great. It's less friction to review bumps later and if someone opens a issue saying that something isn't working you can just add it as a regression test. Can be something simple like build a nixos config with it and see if it didn't fail to open. A simple rfc42 module for the config file it uses would be great too.

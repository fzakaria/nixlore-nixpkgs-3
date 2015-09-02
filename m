From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash build failure on 15.09
Date: Wed, 02 Sep 2015 11:53:00 +0000
Message-ID: <9504.c137045944@nixpkgs.nixlore.dev>
In-Reply-To: <9504@nixpkgs.nixlore.dev>
References: <9504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9504#issuecomment-137045944
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra no longer uses Nix for storing logs, but it still overwrites old logs.

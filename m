From: "codemonkeylabs-de" <codemonkeylabs-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgitPrivate - Can't open user config file ...ssh-config: No such file or directory
Date: Fri, 18 Jan 2019 21:21:14 +0000
Message-ID: <54274.c455691239@nixpkgs.nixlore.dev>
In-Reply-To: <54274@nixpkgs.nixlore.dev>
References: <54274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54274#issuecomment-455691239
X-GitHub-Login: codemonkeylabs-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer ... yes that did it. Thanks. Perhaps adding this bit of info to the warnings in `pkgs/build-support/fetchgit/private.nix` might not be a bad idea...

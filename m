From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jenkins package breaks nix-shell
Date: Thu, 09 Jun 2016 12:38:58 +0000
Message-ID: <14137.c224882100@nixpkgs.nixlore.dev>
In-Reply-To: <14137@nixpkgs.nixlore.dev>
References: <14137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14137#issuecomment-224882100
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if there is a canonical location for .war files. But whatever directory is chosen, beware that there are some places in nixpkgs that expects the "jenkins" attribute to be the war file itself. Those references must be fixed up in the same commit that moves the file.

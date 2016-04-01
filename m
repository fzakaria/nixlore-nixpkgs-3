From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: run daemon with dedicated user as default
Date: Fri, 01 Apr 2016 07:36:42 +0000
Message-ID: <14346.c204292099@nixpkgs.nixlore.dev>
In-Reply-To: <14346@nixpkgs.nixlore.dev>
References: <14346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14346#issuecomment-204292099
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit late, but I think that the best way to use syncthing effectively would be to run it per-user. I remember I experimented with per-user services in the expression for autossh. Not sure if syncthing is able to listen custom ports or it use a specific port, which will be a problem in this case.

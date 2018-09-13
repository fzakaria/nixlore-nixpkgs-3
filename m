From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container with privateNetwork fails to start if name is too long
Date: Thu, 13 Sep 2018 17:51:53 +0000
Message-ID: <38509.c421094806@nixpkgs.nixlore.dev>
In-Reply-To: <38509@nixpkgs.nixlore.dev>
References: <38509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-421094806
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stepped into that bug too, did cost me a afternoon to understand that I do nothing wrong but that this is a bug over different versions of nixos 17.09 and 18.03.

The config looked very basic so I could not believe that this basic functionality (have a container with private network enabled) could be broken.

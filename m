From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Fri, 27 Mar 2020 19:43:30 +0000
Message-ID: <82920.c605284114@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-605284114
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed:
* do not `enableACME` by default
* rename `hostname` to `hostName` (`networking.hostName` seems authoritative enough)
* add `nginx.enable` and `prosody.enable` options to allow turning off nginx/prosody integration & for the sake of documentation

From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow the user to set Transmission's home, download, incomplete and settings dirs
Date: Wed, 30 Sep 2015 07:14:58 +0000
Message-ID: <10144.c144311229@nixpkgs.nixlore.dev>
In-Reply-To: <10144@nixpkgs.nixlore.dev>
References: <10144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10144#issuecomment-144311229
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.transmission.settings` is an attrset, you can set whatever you like there and it'll override the default settings. No need to add these extra options.

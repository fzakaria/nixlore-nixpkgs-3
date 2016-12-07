From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.gitlab doesn't install with grsecurity enabled
Date: Wed, 07 Dec 2016 02:40:31 +0000
Message-ID: <20959.c265339176@nixpkgs.nixlore.dev>
In-Reply-To: <20959@nixpkgs.nixlore.dev>
References: <20959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20959#issuecomment-265339176
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, the gitlab module supports specifying the desired interpreter via
```
services.gitlab.packages.gitlab.ruby
```

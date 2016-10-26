From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Cjdns module enhancments
Date: Wed, 26 Oct 2016 02:32:25 +0000
Message-ID: <19875.c256233851@nixpkgs.nixlore.dev>
In-Reply-To: <19875@nixpkgs.nixlore.dev>
References: <19875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19875#issuecomment-256233851
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do we need bash for? 

?

> The change from if cfg != "" to if cfg != [] might overwrite the config for someone who explicitly set cfg = ""..

I assume you're referring to `confFile`? If so, `confFile = ""` should be a type error.

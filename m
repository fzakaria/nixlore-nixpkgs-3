From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rngd: Fails to start with "can't open any entropy source"
Date: Thu, 08 Nov 2018 19:44:57 +0000
Message-ID: <31648.c437130897@nixpkgs.nixlore.dev>
In-Reply-To: <31648@nixpkgs.nixlore.dev>
References: <31648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31648#issuecomment-437130897
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that the service is failing to start and this is on bare-metal:
```
Available entropy sources:
	Intel/AMD hardware rng
	DRNG
```
I'm on unstable.

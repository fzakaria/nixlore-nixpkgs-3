From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable IPv6 for docker by configuration
Date: Fri, 19 Jul 2024 06:30:23 +0000
Message-ID: <68349.c2238398438@nixpkgs.nixlore.dev>
In-Reply-To: <68349@nixpkgs.nixlore.dev>
References: <68349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68349#issuecomment-2238398438
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be possible to set:

```
virtualisation.docker.daemon.settings.log-opts.max-size = "10m";
```

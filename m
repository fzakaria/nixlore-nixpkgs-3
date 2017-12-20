From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: add patch to fix handling nix urls
Date: Wed, 20 Dec 2017 20:07:53 +0000
Message-ID: <32862.c353169298@nixpkgs.nixlore.dev>
In-Reply-To: <32862@nixpkgs.nixlore.dev>
References: <32862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32862#issuecomment-353169298
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, creating `~/.config/termite/config` with the following content worked:

```
[options]
clickable_url = true
```

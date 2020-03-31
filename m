From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.alarmdecoder: init at v1.13.9
Date: Tue, 31 Mar 2020 07:47:36 +0000
Message-ID: <83583.c606459620@nixpkgs.nixlore.dev>
In-Reply-To: <83583@nixpkgs.nixlore.dev>
References: <83583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83583#issuecomment-606459620
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as of that last push there:

```
> nix-build -A python36Packages.alarmdecoder
/nix/store/i7387ih3liins42k7mxn612crjms3k3b-python3.6-alarmdecoder-1.13.9
> nix-build -A python35Packages.alarmdecoder
error: alarmdecoder-1.13.9 not supported for interpreter python3.5
```

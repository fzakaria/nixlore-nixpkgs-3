From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use HTTPS for all URLs
Date: Thu, 10 Mar 2016 12:20:19 +0000
Message-ID: <13809.c194817378@nixpkgs.nixlore.dev>
In-Reply-To: <13809@nixpkgs.nixlore.dev>
References: <13809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13809#issuecomment-194817378
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more numbers:

```
% git grep -E 'url = "?http://' pkgs | wc -l
8745
% git grep -E 'homepage = "?http://' pkgs | wc -l
13360
```

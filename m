From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Fri, 28 Jul 2017 06:07:59 +0000
Message-ID: <27657.c318568801@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318568801
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 Could you publish the expanded command line of a slow ld-wrapper? For example, add this after `expandResponseParams`:
```
printf "%q\n" "${params[@]}" >/tmp/ld.$$
```

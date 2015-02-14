From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsnapshot module: Pidfile in /run/rsnapshot/
Date: Sat, 14 Feb 2015 13:02:06 +0000
Message-ID: <6302.c74374171@nixpkgs.nixlore.dev>
In-Reply-To: <6302@nixpkgs.nixlore.dev>
References: <6302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6302#issuecomment-74374171
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer: for info about building your system against your local git repo to test your work:

 http://nixos.org/nixos/manual/sec-getting-sources.html

From the bottom of that page:

```
nixos-rebuild switch -I nixpkgs=/my/sources/nixpkgs
```

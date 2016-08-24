From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchcargo is non-deterministic
Date: Wed, 24 Aug 2016 16:39:15 +0000
Message-ID: <14125.c242130355@nixpkgs.nixlore.dev>
In-Reply-To: <14125@nixpkgs.nixlore.dev>
References: <14125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14125#issuecomment-242130355
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way to do it is to call patched nixpkgs from your `configuration.nix`:

```
(import /path/to/nixpkgs {}).exa
```

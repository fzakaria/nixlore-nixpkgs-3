From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rednotebook: 2.8 -> 2.11.1
Date: Fri, 05 Jul 2019 20:05:57 +0000
Message-ID: <64189.c508851772@nixpkgs.nixlore.dev>
In-Reply-To: <64189@nixpkgs.nixlore.dev>
References: <64189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64189#issuecomment-508851772
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's missing the ``journal`` module upon execution.
```
Traceback (most recent call last):
  File "/nix/store/wp06mrdzjbmiyxvz5m2rrsmf6h8zapv4-rednotebook-2.11.1/bin/.rednotebook-wrapped", line 7, in <module>
    import journal
ModuleNotFoundError: No module named 'journal'

```

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: 3.2.8 -> 3.2.9
Date: Wed, 18 Jul 2018 15:41:51 +0000
Message-ID: <43690.c405977055@nixpkgs.nixlore.dev>
In-Reply-To: <43690@nixpkgs.nixlore.dev>
References: <43690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43690#issuecomment-405977055
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluation seems to fail due to a lack of memory:

```
GC Warning: Out of Memory! Heap size: 8418 MiB. Returning NULL!
error: out of memory
```

@grahamc is it sufficientto retrigger ofborg or are there any further things tobe done?

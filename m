From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bean-add: init at 76945c320e6f028223e4420956c80c421c4fe74a
Date: Fri, 30 Sep 2016 07:35:25 +0000
Message-ID: <19083.c250679644@nixpkgs.nixlore.dev>
In-Reply-To: <19083@nixpkgs.nixlore.dev>
References: <19083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19083#issuecomment-250679644
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get

```
./result/bin/bean-add: /nix/store/f31svzv73raxhplzb3kmf2jrcds5ln4b-bean-add-2016-09-29/bin/.bean-add-wrapped: /usr/bin/python: bad interpreter: No such file or directory
./result/bin/bean-add: line 3: /nix/store/f31svzv73raxhplzb3kmf2jrcds5ln4b-bean-add-2016-09-29/bin/.bean-add-wrapped: Success
```

despite the `wrapPythonPrograms` call.

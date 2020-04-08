From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monolith: init at 2.2.2
Date: Wed, 08 Apr 2020 15:19:01 +0000
Message-ID: <84715.r390076515@nixpkgs.nixlore.dev>
In-Reply-To: <84715@nixpkgs.nixlore.dev>
References: <84715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84715#pullrequestreview-390076515
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] checked license
- [x] build on NixOS unstable:
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84715/build.nix
[4 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84715
1 package built:
monolith
```
- [x] tested by downloading and opening `google.de`, works.

Reviewed-by: Emantor <Emantor@users.noreply.github.com>

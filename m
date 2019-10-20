From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tab: init at 7.2
Date: Sun, 20 Oct 2019 20:38:07 +0000
Message-ID: <71466.r304277560@nixpkgs.nixlore.dev>
In-Reply-To: <71466@nixpkgs.nixlore.dev>
References: <71466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71466#pullrequestreview-304277560
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable seems to work
leaf package

```
[3 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/71466
1 package were build:
tab
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-71466]$ nix path-info -Sh ./results/tab
/nix/store/a57xzbc1487vqsyw8qcr266446ymhv1m-tab-7.2       33.4M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>

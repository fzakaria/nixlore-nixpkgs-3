From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rrsync: Make perl a run-time dependency
Date: Sat, 19 Oct 2019 09:33:15 +0000
Message-ID: <71344.r304204850@nixpkgs.nixlore.dev>
In-Reply-To: <71344@nixpkgs.nixlore.dev>
References: <71344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71344#pullrequestreview-304204850
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 71344` [1](https://github.com/Mic92/nix-review)

  1 package were build:
- rrsync

---
```sh
$ head -n 1 results/rrsync/bin/rrsync 
#!/nix/store/939gkqx4mbpf5df0s4vx57ii3n79ppm9-perl-5.30.0/bin/perl
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>

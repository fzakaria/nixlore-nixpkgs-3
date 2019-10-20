From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdrtools: 3.02a06 -> 3.02a09
Date: Sun, 20 Oct 2019 15:19:33 +0000
Message-ID: <71405.c544261875@nixpkgs.nixlore.dev>
In-Reply-To: <71405@nixpkgs.nixlore.dev>
References: <71405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71405#issuecomment-544261875
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @risicle

Locally on nixos:

---
Result of `nix-review pr 71405` [1](https://github.com/Mic92/nix-review)

  1 package are marked as broken and were skipped:
- k9copy (kdeApplications.k3b)

  12 package were build:
- bashburn (kdeApplications.k3b)
  - bombono (kdeApplications.k3b)
  - brasero (kdeApplications.k3b)
  - dvd-slideshow (kdeApplications.k3b)
  - dvdplusrwtools (kdeApplications.k3b)
  - dvdstyler (kdeApplications.k3b)
  - k3b (kdeApplications.k3b)
  - sound-juicer (kdeApplications.k3b)
  - terraform-full (kdeApplications.k3b)
  - terraform-providers.libvirt (kdeApplications.k3b)
  - terraform_0_11-full (kdeApplications.k3b)
  - terragrunt (kdeApplications.k3b)

---
And I can't reproduce ofborg failure when building `cdrtools`  :confused:

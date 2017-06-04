From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cloudinit test
Date: Sun, 04 Jun 2017 15:54:34 +0000
Message-ID: <23173.c306048633@nixpkgs.nixlore.dev>
In-Reply-To: <23173@nixpkgs.nixlore.dev>
References: <23173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23173#issuecomment-306048633
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, but trying to run the test:

```
/tmp/nix-build-cloud-init-0.7.9.drv-0/cloud-init-0.7.9/dist /tmp/nix-build-cloud-init-0.7.9.drv-0/cloud-init-0.7.9
Processing ./cloud_init-0.7.9-py2-none-any.whl
Collecting argparse (from cloud-init==0.7.9)
  Could not find a version that satisfies the requirement argparse (from cloud-init==0.7.9) (from versions: )
No matching distribution found for argparse (from cloud-init==0.7.9)
100 3025k  100 3025k    0     0  1079k      0  0:00:02  0:00:02 --:--:-- 1079k

```

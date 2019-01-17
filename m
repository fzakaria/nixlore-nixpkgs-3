From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.13.1 -> 1.13.2
Date: Thu, 17 Jan 2019 16:11:20 +0000
Message-ID: <54184.c455229836@nixpkgs.nixlore.dev>
In-Reply-To: <54184@nixpkgs.nixlore.dev>
References: <54184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54184#issuecomment-455229836
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. And kubernetes tests run clean locally:
```
/nix/store/y7nlb2gvxldyza7w9fa392hib4xwccma-vm-test-run-kubernetes-rbac-singlenode
/nix/store/c32xdcvkq4ka6x428n5q8biazba2d28c-vm-test-run-kubernetes-rbac-multinode
/nix/store/hlylkd0gzfjshshf6rf8fqyxjwfwizl3-vm-test-run-kubernetes-dns-singlenode
/nix/store/rd3b8hmyl7h4lp48ysijipqdv8xv2634-vm-test-run-kubernetes-dns-multinode
```

ping @srhb

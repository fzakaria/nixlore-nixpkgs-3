From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix CVE-2019-15718
Date: Wed, 04 Sep 2019 15:57:39 +0000
Message-ID: <68032.c527966713@nixpkgs.nixlore.dev>
In-Reply-To: <68032@nixpkgs.nixlore.dev>
References: <68032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68032#issuecomment-527966713
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus: that's not hijacking, it's perfectly on topic.  [The RFC](https://github.com/NixOS/rfcs/blob/master/rfcs/0026-staging-workflow.md#detailed-design) says:
> `staging-next` is branched from `staging` and only fixes to stabilize **and security fixes** shall be delivered to this branch. This branch shall be merged into master when deemed of sufficiently high quality.

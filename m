From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add test driver py copy from vm
Date: Tue, 07 Jan 2020 06:50:09 +0000
Message-ID: <74077.c571459974@nixpkgs.nixlore.dev>
In-Reply-To: <74077@nixpkgs.nixlore.dev>
References: <74077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74077#issuecomment-571459974
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken sharing files between VMs -- at least it looks that way in the ceph tests. Are we supposed to use a different directory now from within the VMs?

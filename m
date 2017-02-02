From: "jekor" <jekor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: Add kernel modules for shared folders support
Date: Thu, 02 Feb 2017 07:28:57 +0000
Message-ID: <8004.c276886905@nixpkgs.nixlore.dev>
In-Reply-To: <8004@nixpkgs.nixlore.dev>
References: <8004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8004#issuecomment-276886905
X-GitHub-Login: jekor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent open-vm-tools no longer uses the vmhgfs kernel module and uses fuse instead. That's the only kernel module I was interested in, so I've created https://github.com/NixOS/nixpkgs/pull/22364 which is working for me.

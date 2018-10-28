From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: 4.0 -> 4.1
Date: Sun, 28 Oct 2018 19:16:43 +0000
Message-ID: <49332.c433733265@nixpkgs.nixlore.dev>
In-Reply-To: <49332@nixpkgs.nixlore.dev>
References: <49332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49332#issuecomment-433733265
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installer test fail is due to too small GC heap in the VMs (https://github.com/NixOS/nixpkgs/pull/49328/files fixes that).

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ansible: Fix connection plugins and add support for NETCONF
Date: Thu, 31 Oct 2019 15:08:53 +0000
Message-ID: <72370.c548421556@nixpkgs.nixlore.dev>
In-Reply-To: <72370@nixpkgs.nixlore.dev>
References: <72370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72370#issuecomment-548421556
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also https://github.com/NixOS/nixpkgs/pull/72370/files#diff-7fba719869598b74dcfbab4a83d750a5R32 looks like a no-op to me.

No `/usr` in https://github.com/ansible/ansible/blob/stable-2.8/lib/ansible/constants.py between v2.4..v2.9.

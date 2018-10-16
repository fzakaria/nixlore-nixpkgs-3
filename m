From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: Hide useless errors when waiting for zpool to be ready
Date: Tue, 16 Oct 2018 09:50:35 +0000
Message-ID: <48546.c430174925@nixpkgs.nixlore.dev>
In-Reply-To: <48546@nixpkgs.nixlore.dev>
References: <48546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48546#issuecomment-430174925
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we maybe set this up so that it only filters that exact message out? I'm worried that we might silence something useful.

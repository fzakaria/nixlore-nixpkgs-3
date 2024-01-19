From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Fri, 19 Jan 2024 08:19:43 +0000
Message-ID: <9415.c1899956784@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-1899956784
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We get issues even with glibc on NixOS, as it's only compatible in a single way (upgrading, not downgrading).  Other C libraries are even worse, e.g. libwayland IIRC.

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: How to purge a packages state?
Date: Mon, 21 Mar 2016 10:00:49 +0000
Message-ID: <14099.c199205549@nixpkgs.nixlore.dev>
In-Reply-To: <14099@nixpkgs.nixlore.dev>
References: <14099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14099#issuecomment-199205549
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general I believe we add state to services only in those cases where you typically want to keep the state (i.e. persist across reboots and nixos version switches).

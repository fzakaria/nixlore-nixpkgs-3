From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: propagate outputs
Date: Fri, 02 Jun 2017 16:39:15 +0000
Message-ID: <26153.c305842566@nixpkgs.nixlore.dev>
In-Reply-To: <26153@nixpkgs.nixlore.dev>
References: <26153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26153#issuecomment-305842566
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought the main advantage would be that `systemPackages = [ gcc ]` will provide the man pages if you have that set up, and (in future) also `nix-env`.

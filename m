From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Add services file for taskwarrior server service
Date: Sun, 15 Nov 2015 13:53:15 +0000
Message-ID: <7771.c156813002@nixpkgs.nixlore.dev>
In-Reply-To: <7771@nixpkgs.nixlore.dev>
References: <7771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7771#issuecomment-156813002
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that the package tarball of the taskwarrior-server package ships some scripts for generating the certificates and keys, though these are not available in the service. Maybe we should alter the taskserver package, so we have multiple outputs there.

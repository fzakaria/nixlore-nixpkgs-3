From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ati-drivers: fix download
Date: Fri, 27 Dec 2013 11:23:36 +0000
Message-ID: <1380.c31257020@nixpkgs.nixlore.dev>
In-Reply-To: <1380@nixpkgs.nixlore.dev>
References: <1380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1380#issuecomment-31257020
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's quite a disadvantage that we don't build unfree packages on Hydra (as we can't distribute them), so we can't easily spot breakages when e.g. updating mesa.

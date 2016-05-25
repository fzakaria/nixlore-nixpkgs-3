From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paxmarks aren't applied
Date: Wed, 25 May 2016 16:46:46 +0000
Message-ID: <15492.c221635881@nixpkgs.nixlore.dev>
In-Reply-To: <15492@nixpkgs.nixlore.dev>
References: <15492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15492#issuecomment-221635881
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From reading `setup.sh` it seems clear the function is defined too late, after setup hooks are sourced. I wonder if this has ever worked...

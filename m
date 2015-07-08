From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HOTFIX: Do not allow GRUB re-installs at the moment!
Date: Wed, 08 Jul 2015 17:55:50 +0000
Message-ID: <8710.c119677800@nixpkgs.nixlore.dev>
In-Reply-To: <8710@nixpkgs.nixlore.dev>
References: <8710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8710#issuecomment-119677800
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should revert the recent changes to the GRUB menu builder? They seem to have made it significantly more complex, and this is the one critical part of NixOS - if we mess up here, users can't roll back to previous configurations.

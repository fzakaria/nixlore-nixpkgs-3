From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix root volume resizing on EC2 KVM instances (M5, C5, etc)
Date: Wed, 02 May 2018 12:35:32 +0000
Message-ID: <39164.c385962642@nixpkgs.nixlore.dev>
In-Reply-To: <39164@nixpkgs.nixlore.dev>
References: <39164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39164#issuecomment-385962642
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've discovered one remaining bug that makes the new instance types fail if you use large root EBS volumes with NixOS. Hoping to get a fix to that in today, then whenever @edolstra has time to make the AMIs, I think we'll be set.

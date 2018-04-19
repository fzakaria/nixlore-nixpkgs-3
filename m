From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix root volume resizing on EC2 KVM instances (M5, C5, etc)
Date: Thu, 19 Apr 2018 17:37:27 +0000
Message-ID: <39164.r113706482@nixpkgs.nixlore.dev>
In-Reply-To: <39164@nixpkgs.nixlore.dev>
References: <39164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39164#pullrequestreview-113706482
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, thanks!

We should probably also backport this to 18.03 and regenerate the AMIs, @edolstra, right?

Reviewed-by: copumpkin <copumpkin@users.noreply.github.com>

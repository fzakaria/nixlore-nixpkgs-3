From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: don't use default /lib64/ when searching for libs
Date: Sat, 09 May 2015 14:19:20 +0000
Message-ID: <7698.c100495792@nixpkgs.nixlore.dev>
In-Reply-To: <7698@nixpkgs.nixlore.dev>
References: <7698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7698#issuecomment-100495792
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do I understand correctly that in this case the motivation is to stop searching impure paths, not to help it find the nix-packaged stuff?

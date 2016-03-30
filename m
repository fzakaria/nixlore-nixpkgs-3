From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-install cannot run unattended because interactive passwd
Date: Wed, 30 Mar 2016 08:09:30 +0000
Message-ID: <14312.c203310858@nixpkgs.nixlore.dev>
In-Reply-To: <14312@nixpkgs.nixlore.dev>
References: <14312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14312#issuecomment-203310858
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't it already not ask the root password if the script is running non-interactively (i.e. stdin is not a terminal)?

From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/triggerhappy: add option user
Date: Mon, 12 Nov 2018 09:31:39 +0000
Message-ID: <49868.c437813495@nixpkgs.nixlore.dev>
In-Reply-To: <49868@nixpkgs.nixlore.dev>
References: <49868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49868#issuecomment-437813495
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. I’ve instead added an option for specifying the user under which triggerhappy should run which allows one to use the root user if it is necessary to get the permission to run certain commands.

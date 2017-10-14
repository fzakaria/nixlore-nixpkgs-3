From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix "batch" command on NixOS
Date: Sat, 14 Oct 2017 21:00:10 +0000
Message-ID: <30423.c336667116@nixpkgs.nixlore.dev>
In-Reply-To: <30423@nixpkgs.nixlore.dev>
References: <30423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30423#issuecomment-336667116
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works fine now on NixOS 17.09 with this patch and looks like it shouldn't break the package on other OSes or without the NixOS module.

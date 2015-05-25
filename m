From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: support user-defined extra binds
Date: Mon, 25 May 2015 21:44:10 +0000
Message-ID: <7993.c105323854@nixpkgs.nixlore.dev>
In-Reply-To: <7993@nixpkgs.nixlore.dev>
References: <7993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7993#issuecomment-105323854
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks very appealing, thanks! :+1: 

This isn't actually using bind mounts, right? The filesystem namespacing takes care of the binding transparently?

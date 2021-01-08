From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/etc: sanitize /etc setup script
Date: Fri, 08 Jan 2021 15:56:08 +0000
Message-ID: <41276.c756832226@nixpkgs.nixlore.dev>
In-Reply-To: <41276@nixpkgs.nixlore.dev>
References: <41276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41276#issuecomment-756832226
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you can use `toJSON` and pass the path to the derivation. In that case its probably clearer to rewrite this script in Python.

I went ahead with the `jq` appoach: https://github.com/NixOS/nixpkgs/pull/108779
doesn't look too ugly, but python would be better still ;-)

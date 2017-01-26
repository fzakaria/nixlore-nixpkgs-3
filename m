From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 11:59:04 +0000
Message-ID: <16654.r18600778@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#pullrequestreview-18600778
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is as far as I got, more review later. Some other notes:

* `/var/setuid-wrapper` isn't clearned up. Could this be a security problem?
* We have permissions-wrappers twice in the path: `PATH="/root/bin:/var/permissions-wrappers:/var/permissions-wrappers`

Apologies for flagging so much, it's a large change. Thanks in any case for taking this on, it's fantastic work!

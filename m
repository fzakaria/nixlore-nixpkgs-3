From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add hostname to /etc/hosts
Date: Mon, 26 Jan 2015 11:08:29 +0000
Message-ID: <5986.c71445421@nixpkgs.nixlore.dev>
In-Reply-To: <5986@nixpkgs.nixlore.dev>
References: <5986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5986#issuecomment-71445421
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS, `nss_myhostname` ensures that the hostname resolves to a local IP address, so this should not be necessary.

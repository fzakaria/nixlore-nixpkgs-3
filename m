From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rewrite acpid module in a more generic way
Date: Tue, 19 Jan 2016 11:25:13 +0000
Message-ID: <12458.c172822371@nixpkgs.nixlore.dev>
In-Reply-To: <12458@nixpkgs.nixlore.dev>
References: <12458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12458#issuecomment-172822371
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably keep the options that pre-date #12441. However, they can be implemented using `services.acpid.events`.

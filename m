From: "ryao" <ryao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ZFS in kernel support.
Date: Mon, 15 Oct 2012 17:21:00 +0000
Message-ID: <145.c9453462@nixpkgs.nixlore.dev>
In-Reply-To: <145@nixpkgs.nixlore.dev>
References: <145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145#issuecomment-9453462
X-GitHub-Login: ryao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That involves something known as a GPL exported symbol. ZFS does not use any of these. Nvidia wanted to use one and requested that the GPL restriction be removed. Alan Cox did not like that.

From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison2: Fix Darwin runtime crash
Date: Thu, 28 Jun 2018 12:41:45 +0000
Message-ID: <42722.c401021004@nixpkgs.nixlore.dev>
In-Reply-To: <42722@nixpkgs.nixlore.dev>
References: <42722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42722#issuecomment-401021004
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, since this adds a "patches" attribute --even if empty on non-darwin-- this triggers mass rebuilds (see tags the bot added).  Can this be sent to staging instead?

From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Wed, 02 Jan 2019 20:47:41 +0000
Message-ID: <52983.c450980391@nixpkgs.nixlore.dev>
In-Reply-To: <52983@nixpkgs.nixlore.dev>
References: <52983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52983#issuecomment-450980391
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In that case I propose we revert it here for now and branch off from there. Both copumpkin and I have a testing jobset for darwin so we can reuse that and with the increased capacity we don't have to worry too much about holding up other builds. There are currently 2 darwin jobs in the queue 😄 .

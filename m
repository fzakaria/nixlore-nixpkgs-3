From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2-cutter: 1.3 -> 1.4
Date: Sat, 30 Jun 2018 17:42:15 +0000
Message-ID: <42572.c401555830@nixpkgs.nixlore.dev>
In-Reply-To: <42572@nixpkgs.nixlore.dev>
References: <42572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42572#issuecomment-401555830
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think that's probably best too.  Should we merge this as-is and handle pinning r2 in a future PR?

i'm sad I haven't sorted why it crashes for me but since it seems unrelated to Cutter (since r2 on master crashes for me, Cutter 1.3 crashes the same as 1.4) I think we can go ahead with this?

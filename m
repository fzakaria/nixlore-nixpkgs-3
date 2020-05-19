From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw-tes3mp: fix working
Date: Tue, 19 May 2020 18:45:37 +0000
Message-ID: <88061.c631009958@nixpkgs.nixlore.dev>
In-Reply-To: <88061@nixpkgs.nixlore.dev>
References: <88061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88061#issuecomment-631009958
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SeTSeR Thanks. Though I think its too much of workarounds now. All that gcc8 and gcc9 mixing will likely make tes3mp break again soon. So instead I've added a quick code patch to make it build under gcc9 until upstream fixes that

@GrahamcOfBorg build openmw-tes3mp

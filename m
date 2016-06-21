From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcftools: init at 1.3.1
Date: Tue, 21 Jun 2016 21:01:43 +0000
Message-ID: <16379.c227570597@nixpkgs.nixlore.dev>
In-Reply-To: <16379@nixpkgs.nixlore.dev>
References: <16379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16379#issuecomment-227570597
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't worry @nckx. I hope have some time before the weekend for:
- Linking both to htslib 
- ncurses library optional for samtools because it is only required by the 'tview' subcommand and my mistake by adding it to bcftools also.

Regards

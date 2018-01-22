From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckb: 0.2.8 -> 0.2.9 + project moved
Date: Mon, 22 Jan 2018 21:39:54 +0000
Message-ID: <34142.c359574098@nixpkgs.nixlore.dev>
In-Reply-To: <34142@nixpkgs.nixlore.dev>
References: <34142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34142#issuecomment-359574098
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nadrieril thanks for this. The modprobe PR (#33287) has just been merged (I bumped the issue in IRC), so it shouldn't be necessary to include the changes in this PR anymore.

Somewhat relatedly, I'm not usually a fan of PRs that combine many changes into one - in particular because the modprobe patch had already been reviewed and was ready for merged. I do agree however that it felt like things were moving quite slowly; I suppose the repo maintainers likely just have their hands full at the moment.

Back on topic, I've tested this PR on my system with no problems. Though as @7c6f434c suggests it would be good to point the homepage URL at the [new location](https://github.com/ckb-next/ckb-next) of ckb-next.

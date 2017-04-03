From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.dnsExtensionMechanism = true as default breaks my DNS queries in 17.03
Date: Mon, 03 Apr 2017 14:11:40 +0000
Message-ID: <24433.c291155151@nixpkgs.nixlore.dev>
In-Reply-To: <24433@nixpkgs.nixlore.dev>
References: <24433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24433#issuecomment-291155151
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK.  They might, but so far I've only seen one person who needed `= true` and then this issue (needing `= false`), so I'm inclined *not* to change the default `= true` (yet).

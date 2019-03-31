From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Sun, 31 Mar 2019 20:56:51 +0000
Message-ID: <57837.c478382870@nixpkgs.nixlore.dev>
In-Reply-To: <57837@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-478382870
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas I was wondering something similar - can we do something to "enable" the disable flag by default? Otherwise the extra patch is going to be a bit larger than I was thinking, if we have to actually reverse the flag and change all the places the flag is used.

I saw that you went ahead and disabled it for now, thanks. I'll probably leave this for a few days at least, and try to get some input from the Arch packager in the meantime, etc.

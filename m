From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: add 3.80
Date: Sun, 28 Jul 2019 09:39:48 +0000
Message-ID: <65469.c515748350@nixpkgs.nixlore.dev>
In-Reply-To: <65469@nixpkgs.nixlore.dev>
References: <65469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65469#issuecomment-515748350
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now tested the driver and successfully printed using duplex and borderless and seems to work well. Only thing is I couldn't combine borderless and duplex, but that is probably a limitation on the printer side.

So this is basically ready. Should I squash the commits? Is this fetchpatch usage good? I went with a specific commit, since technically master could change, and used the referred repository as I am not sure where these patches originally originated from.

Thanks for the help @symphorien :bowing_man:

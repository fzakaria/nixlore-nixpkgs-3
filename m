From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pool not being exported properly when using ZFS
Date: Tue, 04 Apr 2017 19:58:56 +0000
Message-ID: <24556.c291614488@nixpkgs.nixlore.dev>
In-Reply-To: <24556@nixpkgs.nixlore.dev>
References: <24556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24556#issuecomment-291614488
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I rebooted, it isn't set if I check with ```zdb```

If I boot setting the hostid as a kernel parameter it works fine and is being set when I check with ```zdb```.

Do you happen to know how NixOS sets the hostid so maybe I could do the same on Arch? Using the kernel parameter works, but seems a bit like a hack...

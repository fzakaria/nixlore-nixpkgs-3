From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.03] bluetoothd segfault
Date: Fri, 12 Apr 2019 18:40:58 +0000
Message-ID: <59329.c482681014@nixpkgs.nixlore.dev>
In-Reply-To: <59329@nixpkgs.nixlore.dev>
References: <59329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59329#issuecomment-482681014
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace I have absolutely no clue why but I can no longer reproduce the issue.
> I tried it yesterday for hours but even the builds that segfaulted every single time (verified with the logs I saved) do no longer segfault.

Did you stop all the bluetooth services and then somehow run them manually to test?
That could have been why.

Though I've seen reports of segfaults for autoconnecting bluetooth headsets. So It could be an upstream issue if you're able to investigate further.

> Sorry to have pinged you on this prematurely. I am closing the issue until I encounter it again.

No problem :smile:

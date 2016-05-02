From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popcorn Time is missing runtime dependencies
Date: Mon, 02 May 2016 20:24:46 +0000
Message-ID: <15120.c216352288@nixpkgs.nixlore.dev>
In-Reply-To: <15120@nixpkgs.nixlore.dev>
References: <15120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15120#issuecomment-216352288
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found some information [here](https://www.reddit.com/r/PopCornTime/comments/3q5cow/the_history_of_popcorn_time_and_the_future) but I honestly don't know: popcorntime.sh development is more or less active but there hasn't been a release in while.

On the other hand popcorntime.ag is lying: they (whoever they are) [say](http://popcorntime.ag/official-statement.html#Malware2) the windows installer of the original version contains a malware and provide this [scan](https://www.virustotal.com/en/file/8865340cf24731a28a8f2916e049dbbaff8424315817b39e0ddffafdb8f38318/analysis/) as a proof. I checked myself with the same service they used and have found [nothing](https://www.virustotal.com/en/file/a7ab4761c353244f1fcabcb1ffc227e2fc29fa94b4d3d0ac5688b0db77b24f6d/analysis/) and [nothing](https://www.virustotal.com/en/url/bb15c6ab9e44c84c785569052d0e3e031f6d16160531e867857aae92b6773816/analysis/). The hash in the analysis they present doesn't match so I can only think they submitted another file.
They also accuse project butter of being a money laundering scheme. Money laundering with an open source project is by itself ridiculous even more they only accept donations through this bitcoin address `1Neb2kGPSgay4ETGcqFdXA7xjV8eqgjMJZ` that has received a mere 0.00025 BTC.

They are probably just marketing their own fork but I don't really like this kind of behavior. That said,
popcorntime.ag application seem to use a different api and it didn't import the database of the original application (maybe it's just using a different path) so I'd rather a fork with retro-compatibility.

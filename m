From: "antondollmaier" <antondollmaier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Writes stall using LUKS on Atom 3xxx Processor
Date: Wed, 01 May 2019 16:18:42 +0000
Message-ID: <40282.c488330122@nixpkgs.nixlore.dev>
In-Reply-To: <40282@nixpkgs.nixlore.dev>
References: <40282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40282#issuecomment-488330122
X-GitHub-Login: antondollmaier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to thank you for reporting and documenting this issue, although I don't have any connection to NixOS.

After acquiring a new main board with an Intel Atom CPU like yours, writes were stalled for me as well. It took me two days to identify the board as root cause and five minutes to find this bug report. Now, with the blacklisted QAT modules, dm-crypt fully works again.

Thanks again!

(If you don't like this offtopic comment on this issue, feel free to remove it. I just wanted to say thanks)

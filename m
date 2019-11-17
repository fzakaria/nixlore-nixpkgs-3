From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mitigating the JCC Intel erratum
Date: Sun, 17 Nov 2019 18:16:19 +0000
Message-ID: <73412.c554771638@nixpkgs.nixlore.dev>
In-Reply-To: <73412@nixpkgs.nixlore.dev>
References: <73412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73412#issuecomment-554771638
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hopefully the recent microcode releases (#73301, #73383, EDIT: and #73497, weee) include the mentioned change? Just to confirm... :)

They should. To be clear though, the microcode update makes any such instructions enormously slower on the affected processors. That's an improvement on occasionally crashing the CPU, I suppose.

> I think splitting the arch sets an important precedent, perhaps this should go through the RFC process?

No objections, but I'm not sure how to get that started.

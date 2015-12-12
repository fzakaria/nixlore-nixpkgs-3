From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Sat, 12 Dec 2015 13:06:32 +0000
Message-ID: <11557.c164148534@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-164148534
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought that open source projects are free of law stuff.. Damn bureaucracy.

Nope, sorry. Quite the contrary.

Unless you specify anything (outbound licence, CLA, etc.), the default still remains full copyright held by each author for their own contribution. Meaning that it’s not legally usable by anyone, unless they get an explicit permission (i.e. license) from _every single author_. That’s been the case in the US since the 80’s (thank CONTU for this idea) and in the EU since ’91. Personally, I think copyright is not the ideal right to cover computer programs, but that’s what we have now and have to live with it.

Also, don’t forget that copyleft (and with it the whole FOSS idea and movement) started as a legal hack to twist copyright into giving people the four freedoms. So, unless/until the law changes, FOSS is defined through legal hacks such as FOSS licences (and CLA/CAA to make governance easier), and as such depends on copyright. It has to use copyright to bypass the defaults.

Think of it like if you get a router and it’s got this bizarre combination of which ports are open or closed. If you want to have a sane (or custom) port set-up, you don’t “not use” the firewall, but you make heavy use of the firewall to override the defaults.

Again, yes, silly overhead, but sadly needed. Just like documentation and QA :stuck_out_tongue_winking_eye: 

Now we’re really getting off topic. It’s important stuff and I’m happy to share my experience and thoughts, but in this PR I’ll stop answering generic legal questions and answer only questions that are _directly_ relevant to the original issue.

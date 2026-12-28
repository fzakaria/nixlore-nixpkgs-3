From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cxxbridge` related build failure: `taskwarrior3` & `katvan`
Date: Mon, 28 Dec 2026 19:40:35 +0000
Message-ID: <608140.c8162094229@nixpkgs.nixlore.dev>
In-Reply-To: <608140@nixpkgs.nixlore.dev>
References: <608140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608140#issuecomment-8162094229
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228194035.0tv74jjowXrl55goixW_IrJkcNz1yyjGZHFxJGOQLIU@z>

Yes, confirmed this breakage was introduced by #586088. My Rust knowledge isn't up to having an opinion on whether the LLM-generated fix is ideal; it's probably worth someone (a) checking if the upstream Taskwarrior folks are aware of and affected by this, and (b) checking how other packages broken by this update have resolved things. I can add that to my backlog, but if someone else can do that bit of digging I'd be very grateful!

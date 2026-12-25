From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [feat] NixOS virtual machines asynchrounous test library
Date: Fri, 25 Dec 2026 01:25:23 +0000
Message-ID: <604045.c8052094167@nixpkgs.nixlore.dev>
In-Reply-To: <604045@nixpkgs.nixlore.dev>
References: <604045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604045#issuecomment-8052094167
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225012523.aerlLHZEjppTi-ZBdcL7ggLcXYumPheldIp7dBMx7z4@z>

I mean.. you can run async functions just fine. `testScript` is a normal Python script, you can write async functions and use `asyncio` to run them. I'm thinking you're referring to the test routines as well, which could be possible but I really wonder what is the usecase?

Moving to Rust, as your post also seems to be implying, would be much harder and honestly I don't think it's useful at all.

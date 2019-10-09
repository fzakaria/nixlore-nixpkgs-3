From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard layout defaults to QWERTY in display managers
Date: Wed, 09 Oct 2019 21:08:19 +0000
Message-ID: <38481.c540198777@nixpkgs.nixlore.dev>
In-Reply-To: <38481@nixpkgs.nixlore.dev>
References: <38481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38481#issuecomment-540198777
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea what really did the trick but after I upgraded to NixOS 19.09 today, LightDM suddenly uses the correct layout (QWERTZ / German in my case). I literally didn't change anything in my config before so at some point between 19.03.173575.0e0ee084d6d and 19.09.716.88bbb3c8096 at least for LightDM this seems to be fixed. I'm closing this now since my initial issue is resolved, even though I don't why/how exactly.

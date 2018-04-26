From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow chromium build is blocking channels
Date: Thu, 26 Apr 2018 20:18:24 +0000
Message-ID: <39476.c384775845@nixpkgs.nixlore.dev>
In-Reply-To: <39476@nixpkgs.nixlore.dev>
References: <39476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39476#issuecomment-384775845
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just want to clear up a few misconceptions in this thread.

First, I want to make sure that everyone understands that disabling chromium in the tested set *does likely mean* that every user would have to rebuild chromium, because if the *build* fails (which is what we are seeing) there is no longer anything holding back the channel bump.

Second, there is no one that disputes that this would be absolutely horrendous UX and bound to cause users to be quite angry -- with reason. The possibility of disabling it was mentioned because at the time, there was no likely solution being worked on by anyone, and if we don't find a fix, we can't just hold back 18.03 indefinitely. We just don't have the necessary kind of release granularity. If this doesn't work, and no one else has a solution in the works, we'll still have to discuss it. I'll reopen this if that is the case. Let's hope not. :)

Also thanks everyone for their thoughts on the matter!

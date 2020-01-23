From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasher: init at 2018-04-03
Date: Thu, 23 Jan 2020 14:21:46 +0000
Message-ID: <78051.c577701979@nixpkgs.nixlore.dev>
In-Reply-To: <78051@nixpkgs.nixlore.dev>
References: <78051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78051#issuecomment-577701979
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @worldofpeace When I go to `File > Import From Training Text` and add a text file, it hangs on “Training on User Text 100%”. Maybe you have a idea what goes wrong here. Maybe it’s just a bug in the app.

I'm not sure how to use this tool, perhaps you can run it with `G_MESSAGES_DEBUG=all` to see if there's any output. A guess could be is it's not good at reporting its progress and goes from `1%` to `100%` while still having a lot to do.

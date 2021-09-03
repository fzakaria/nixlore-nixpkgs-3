From: "stkrelax" <stkrelax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes on upload
Date: Fri, 03 Sep 2021 06:45:12 +0000
Message-ID: <58273.c912298739@nixpkgs.nixlore.dev>
In-Reply-To: <58273@nixpkgs.nixlore.dev>
References: <58273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58273#issuecomment-912298739
X-GitHub-Login: stkrelax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suffered from the same issue. It happened to me twice and each time I tackled it differently.
> 
> Note: I'm using GNU/Linux Ubuntu 18.04, slack installed by snap.
> 
> First time, it was because of navigating to a directory with a gif file, as mentioned by the folks here. If this is the case, you can solve this by editing `~/.config/Slack/Preferences`. You will find there the path containing the gif file. Change the path to anywhere not containing the git file. Save the file, restart slack. It should work just fine now.
> 
> Second time, it wasn't because of a gif file. It just happened that I opened slack one day and the upload file window will cause slack to crash. I stopped slack, removed the cache directory: `~/snap/slack/common/.cache`, and launched slack again. Everything is back to normal.

@ahmad-elkomey 
TRIPPLE Thanks for the cache clean idea !! works like charm

From: "goetzst" <goetzst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak3 selectors missing
Date: Tue, 20 Sep 2016 08:38:25 +0000
Message-ID: <18772.c248239743@nixpkgs.nixlore.dev>
In-Reply-To: <18772@nixpkgs.nixlore.dev>
References: <18772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18772#issuecomment-248239743
X-GitHub-Login: goetzst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the insight, I did try using teamspeak-client too. The used grep command also should not care wether it is written with a _ or -. Which led me to belive that the query didn't return teamspeak in the first place.
After some more mindless trying of some comands I finaly got an error regarding the licence of teamSpeak3. For 16.09+ it is listed as an unfree package.
So adding allowUnfree = true; to my config solved the problem.

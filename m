From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: crash on meeting start
Date: Sat, 18 Feb 2017 23:16:48 +0000
Message-ID: <20008.c280882530@nixpkgs.nixlore.dev>
In-Reply-To: <20008@nixpkgs.nixlore.dev>
References: <20008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20008#issuecomment-280882530
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bdimcheff Thanks for the heads up, I hadn't noticed zoom got updated.

Looks like I'm in the same boat now. The new zoom works for me except for video, so at least it no longer crashes at the start of a meeting.

Trying to figure out the remaining problem, it looks like it doesn't get the video feed from my webcam. I have a Logitech C310, and it seems to work everywhere but in zoom, including guvcview, chromium, and firefox. In zoom, once I start a meeting, the zoom seems to find my webcam and the webcam light comes on, but I don't get any video on my screen. Recording just gives me a black frame too. Audio seems to work fine. Is that what you're seeing? If this isn't just me, I can open a separate ticket and maybe reach out to zoom support.

From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Working Emoji Config for Desktop Users?
Date: Mon, 22 Jul 2019 18:51:16 +0000
Message-ID: <65279.c513908491@nixpkgs.nixlore.dev>
In-Reply-To: <65279@nixpkgs.nixlore.dev>
References: <65279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65279#issuecomment-513908491
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One could argue that Sway should clamp the title bars, but all the same, I saw a huge "😈" in my `gomuks` session today in Termite, partially obscuring the messages above and below it. Similarly, Chrome's build process includes emoji output which is comical when I catch it flying by. Other comments in other nixpkgs issues indicate other users have oversize emojis in some apps also.

I do think other application bugs come into play though. For example, this is what Firefox looks like, but I know this can be at least partially fixed by blocking Mozilla's built in emoji font with fontconfig, but I don't really understand why and was never able to get it completely working.

[https://user-images.githubusercontent.com/327028/61657057-561ec200-acc2-11e9-9cc2-c56b023143eb.png](https://user-images.githubusercontent.com/327028/61657057-561ec200-acc2-11e9-9cc2-c56b023143eb.png)

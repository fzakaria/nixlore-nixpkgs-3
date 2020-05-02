From: "abangser" <abangser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Desktop entry won't open bluejeans
Date: Sat, 02 May 2020 21:58:38 +0000
Message-ID: <86498.c623019998@nixpkgs.nixlore.dev>
In-Reply-To: <86498@nixpkgs.nixlore.dev>
References: <86498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86498#issuecomment-623019998
X-GitHub-Login: abangser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, played with this a bit today including on a clean build of my system. I think the issue with the menu icon was from a different download so going to consider that a red herring. With the clean install there is actually no launch icon provided at all but I can run the app so that is fine.

However on a clean install from nix config of `bluejeans-gui` the app successfully installs and is able to handle the SSO redirect. It does say it is installing bluejeans-1.32 instead of what I thought should be 2.1 but given it is functioning I am going to chalk this up to a strange state that I didn't realise and thank you for your time! If any of further debugging is helpful to you lemme know and I can join in, but for now I will close this.

Thanks!

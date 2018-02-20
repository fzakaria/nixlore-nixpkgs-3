From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: init at 2.32
Date: Tue, 20 Feb 2018 19:29:33 +0000
Message-ID: <34687.c367091436@nixpkgs.nixlore.dev>
In-Reply-To: <34687@nixpkgs.nixlore.dev>
References: <34687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34687#issuecomment-367091436
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should include the ones that are necessary for the operation. Which ones are optional?

The config file allows you to map gestures to arbitrary commands. The default configuration (https://github.com/bulletmark/libinput-gestures/blob/master/libinput-gestures.conf) uses xdotool for three-finger swipes to the left and right, as well as for pinches.

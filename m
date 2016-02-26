From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: 43.0.4 -> 44.0
Date: Fri, 26 Feb 2016 15:06:47 +0000
Message-ID: <12646.c189316083@nixpkgs.nixlore.dev>
In-Reply-To: <12646@nixpkgs.nixlore.dev>
References: <12646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12646#issuecomment-189316083
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0 

> To support unicode-range descriptor for webfonts, font matching under Linux now uses the same font matching code as other platforms

Does that mean that firefox is not using `fontconfig` settings anymore?
In the latest unstable firefox 44.0.2 japanese text rendering look broken. (was working fine in 43.0.4)

![firefox-44 0 2-font](https://cloud.githubusercontent.com/assets/367880/13355765/5379ee36-dce5-11e5-9db5-33fe8003c7e8.png)

I just would like to know if this is a upstream issue or something that can be fixed in nixpkgs.

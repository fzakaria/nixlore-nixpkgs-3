From: "sachin-sankar" <sachin-sankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.19.0 -> 1.19.1
Date: Tue, 15 Dec 2026 17:10:48 +0000
Message-ID: <602422.c7743249073@nixpkgs.nixlore.dev>
In-Reply-To: <602422@nixpkgs.nixlore.dev>
References: <602422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602422#issuecomment-7743249073
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I built on `aarch64-darwin`. I ran:
> 
> > APP=results/localsend-aarch64-darwin/Applications/LocalSend.app
> > defaults read "$PWD/$APP/Contents/Info.plist" CFBundleShortVersionString
> 1.19.1
> 
> > open "$APP" # it opened the app
> 
> I transfered a file successfully. ✅

For some reason GitHub actions runner for Darwin has been failing to run, this helps thank you.

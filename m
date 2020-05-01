From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Desktop entry won't open bluejeans
Date: Fri, 01 May 2020 23:12:14 +0000
Message-ID: <86498.c622605975@nixpkgs.nixlore.dev>
In-Reply-To: <86498@nixpkgs.nixlore.dev>
References: <86498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86498#issuecomment-622605975
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get any browser tabs opening. I guess, for communication with the browser you need to allow for `PATH` environment variable to go through. Try removing the `env -i DISPLAY=$DISPLAY HOME=$HOME XDG_RUNTIME_DIR=$XDG_RUNTIME_DIR` part. Regarding the initial problem, I don't know the answer to that, but now that you have a working configuration you should be able to experiment with it to see which part is making it work.

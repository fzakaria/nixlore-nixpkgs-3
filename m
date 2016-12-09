From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipelight lacks mozilla plugin
Date: Fri, 09 Dec 2016 15:04:06 +0000
Message-ID: <21004.c266034781@nixpkgs.nixlore.dev>
In-Reply-To: <21004@nixpkgs.nixlore.dev>
References: <21004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21004#issuecomment-266034781
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We definitely have a separate `flashplayer`.

Right. I did try that yesterday, but on a different machine than I'm using now. (Sorry for the confusion.) With firefox.enableAdobeFlash = true, HBO Nordic didn't report any error about missing flash, but when I pressed play on a video it was showing me the "loading" screen forever... (I found that other people have had this issue and solved it with pipelight).

> But maybe pipelight downloads a Windows version and runs it under Wine…

Right, that is my understanding, pipelight enable Linux systems to run _Windows_ plugins (unmodified).

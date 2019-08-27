From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ckb-next : The "*" script could not be loaded. please check your animation directory
Date: Tue, 27 Aug 2019 11:29:28 +0000
Message-ID: <67371.c525259891@nixpkgs.nixlore.dev>
In-Reply-To: <67371@nixpkgs.nixlore.dev>
References: <67371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67371#issuecomment-525259891
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, yeah there are definitely problems with ckb-next on master - I haven't noticed them since I run the release channel of nixpkgs on all my machines (and also because the machine with all my Corsair equipment has been unplugged for months...).
> 
> I'm seeing this when I try to start `ckb-next`:
> 
> ```
> qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> 
> Aborted
> ```
> 
> Is this what your point about Qt is referring to, or something else?
> 
> There's already a PR for updating to 0.4.0 (#60262), it just needs some TLC from the nixpkgs maintainers.

The issue is now closed, i fixed both with #67417 and #67495 ^

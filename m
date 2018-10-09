From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.2.2 -> 2.3.0
Date: Tue, 09 Oct 2018 10:07:15 +0000
Message-ID: <47827.c428136053@nixpkgs.nixlore.dev>
In-Reply-To: <47827@nixpkgs.nixlore.dev>
References: <47827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47827#issuecomment-428136053
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47827&attempt_id=c5cec921-36e5-4f6f-9063-8b9bb63bf937)

Attempted: audacity

Partial log (click to expand)
```
          ^~
widgets/Ruler.cpp:3108:13: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'if'
             mParent->mOldPlayRegionStart = mParent->mPlayRegionStart;
             ^~~~~~~
widgets/Ruler.cpp: In member function 'void AdornedRulerPanel::ShowMenu(const wxPoint&)':
widgets/Ruler.cpp:3377:16: warning: variable 'ruleritem' set but not used [-Wunused-but-set-variable]
    wxMenuItem *ruleritem;
                ^~~~~~~~~
building of '/nix/store/f6vjw4w0x3fmd4yxypd4hpgcc6jmyzzv-audacity-2.3.0.drv' timed out after 3600 seconds
error: build of '/nix/store/f6vjw4w0x3fmd4yxypd4hpgcc6jmyzzv-audacity-2.3.0.drv' failed
```

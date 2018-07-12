From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heavy screen flickering in recording
Date: Thu, 12 Jul 2018 21:46:46 +0000
Message-ID: <43434.c404661133@nixpkgs.nixlore.dev>
In-Reply-To: <43434@nixpkgs.nixlore.dev>
References: <43434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43434#issuecomment-404661133
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this with simplescreenrecorder and [ffmpeg](https://trac.ffmpeg.org/wiki/Capture/Desktop). I'm using Plasma with OpenGL 3.1 compositing and Intel integrated video. The flicker stops if I select XRender compositing (System settings > Display and monitor > Compositor > Rendering backend), or if I temporary disable compositing with Ctrl+Alt+F12 (System settings > Shortcuts > Global shortcuts > KWin > Suspend compositing).

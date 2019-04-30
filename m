From: "winterdeaf" <winterdeaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwin_x11 crashes when switching virtual desktop
Date: Tue, 30 Apr 2019 20:09:37 +0000
Message-ID: <60312.c488096966@nixpkgs.nixlore.dev>
In-Reply-To: <60312@nixpkgs.nixlore.dev>
References: <60312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60312#issuecomment-488096966
X-GitHub-Login: winterdeaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar problem - broken animations, and the task switcher (Ctrl-Tab) was making kwin_x11 crash. I solved it by changing the compositor rendering backend (Settings -> Display and monitor -> Compositor) from OpenGL 2.0 to OpenGL 3.1 and back.

Sadly the last update seemed to break many things - I needed to reinstall some kwin_scripts I used, and I still encounter some glitches now and then.

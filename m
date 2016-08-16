From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Tue, 16 Aug 2016 12:22:34 +0000
Message-ID: <10950.c240085894@nixpkgs.nixlore.dev>
In-Reply-To: <10950@nixpkgs.nixlore.dev>
References: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-240085894
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar That gets steam itself running, but I am seeing issues with all the 3D games I tried:
- Dota 2 comes up with 'Failed to create an OpenGL context. Your graphics card must support at least OpenGL v3.1.'
- Dead Island crashes, stdout shows `CLOG: [CGame::AppWindowInit] Could not create GL context: GLXBadFBConfig[OpenGL] "Context" created.TTL_ASSERT:`
- Distance silently crashes

2D games I tested launched OK (Hammerwatch, Factorio, Binding of Isaac: Rebirth). glxgears runs fine, [here](http://sprunge.us/UXNf)'s the output of glxinfo.

From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5: plasma 5.6 responds slowly
Date: Sat, 14 May 2016 15:15:27 +0000
Message-ID: <15450.c219225657@nixpkgs.nixlore.dev>
In-Reply-To: <15450@nixpkgs.nixlore.dev>
References: <15450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15450#issuecomment-219225657
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plasma is pretty well-known for exposing graphics driver bugs. What type of graphics hardware do you have, and what drivers are you using? You may find other Plasma users with similar hardware are having the same experience. It may also help to change the rendering backend under `System Settings > Display and Monitor > Compositor`.

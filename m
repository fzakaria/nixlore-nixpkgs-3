From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE desktop effects not working
Date: Tue, 18 Apr 2017 13:34:54 +0000
Message-ID: <24988.c294845960@nixpkgs.nixlore.dev>
In-Reply-To: <24988@nixpkgs.nixlore.dev>
References: <24988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24988#issuecomment-294845960
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by switching from OpenGL to XRender in System Settings -> Hardware -> Display and Monitor -> Compositor.

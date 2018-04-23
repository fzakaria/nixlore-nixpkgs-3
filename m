From: "vonpost" <vonpost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine: Can not play h264 video.
Date: Mon, 23 Apr 2018 20:45:24 +0000
Message-ID: <39334.c383716868@nixpkgs.nixlore.dev>
In-Reply-To: <39334@nixpkgs.nixlore.dev>
References: <39334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39334#issuecomment-383716868
X-GitHub-Login: vonpost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like I said in #36729 the commit here vonpost/nixpkgs@94c2c9b fixes it. But it's a really ugly hack that requires you to rebuild Qt (which takes a while). If you desperately want h264 then that's an option until someone with more knowledge properly fixes this.

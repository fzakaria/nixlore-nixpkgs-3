From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xf86-video-intel: release is very old and possibly incompatible with current kernel; consider building from git?
Date: Wed, 18 Jan 2017 13:08:34 +0000
Message-ID: <21953.c273470779@nixpkgs.nixlore.dev>
In-Reply-To: <21953@nixpkgs.nixlore.dev>
References: <21953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21953#issuecomment-273470779
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar from my understanding the driver the DDX driver `xf86-video-intel` is not responsible for 3D acceleration but for 2D. Mesa should be enough for 3D.

From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-applet-volumewin7mixer fix missing dependency
Date: Thu, 02 Apr 2020 12:52:34 +0000
Message-ID: <79088.c607827276@nixpkgs.nixlore.dev>
In-Reply-To: <79088@nixpkgs.nixlore.dev>
References: <79088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79088#issuecomment-607827276
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently switched to 20.03 and I also can't reproduce. So I guess we can close this.

The issue I had was that was that the applet was displaying a qml error instead of its UI. The error was about a dependency not found (QtMultimedia). I don't remember the exact error message though.

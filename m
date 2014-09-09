From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing icons in Ekiga
Date: Tue, 09 Sep 2014 21:21:46 +0000
Message-ID: <4015.c55037866@nixpkgs.nixlore.dev>
In-Reply-To: <4015@nixpkgs.nixlore.dev>
References: <4015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4015#issuecomment-55037866
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the gsettings part maybe you have to add dconf to system packages. For the icons, I'm not sure you are still using the old ekiga. grep for "icon" in the ekiga executable.

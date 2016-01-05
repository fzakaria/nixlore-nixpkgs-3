From: "geraldus" <geraldus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox hangs system
Date: Tue, 05 Jan 2016 13:10:37 +0000
Message-ID: <12108.c168994119@nixpkgs.nixlore.dev>
In-Reply-To: <12108@nixpkgs.nixlore.dev>
References: <12108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12108#issuecomment-168994119
X-GitHub-Login: geraldus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vkleen thank you very much, I've enabled **Use host I/O cache** and it seemed to solve the issue.  However when I launched **Chromium** my system hanged again.  So, it seems the issue somehow related to Chromium, because all past times I had Chromium launched, but this time I decided to exit all apps before running VirtualBox.  I'll try to test VirtualBox with other apps and try to google about possible Chromium impact on VirtualBox.

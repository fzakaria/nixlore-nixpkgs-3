From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSConnect does not work with GDM
Date: Sat, 20 Apr 2019 09:26:19 +0000
Message-ID: <59907.c485077579@nixpkgs.nixlore.dev>
In-Reply-To: <59907@nixpkgs.nixlore.dev>
References: <59907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59907#issuecomment-485077579
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting ! Thank you for getting back to me :)
Moving the package to `environment.systemPackages` fixed the issue - thank you for that !

To summarize, `gnomeExtensions.gsconnect` in
* user packages with GDM - does not work
* user packages with LightDM - does work
* system packages with GDM - does work

Would you like to leave this issue open or close it ? 
Is there a piece of documentation stating that this package needs to be in system packages that I missed - or would we need to add it someplace ? thanks !

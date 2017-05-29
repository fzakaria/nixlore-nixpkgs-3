From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lightdm does not "remember" user session
Date: Mon, 29 May 2017 18:02:06 +0000
Message-ID: <10349.c304708634@nixpkgs.nixlore.dev>
In-Reply-To: <10349@nixpkgs.nixlore.dev>
References: <10349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10349#issuecomment-304708634
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cumber is still an issue for you? If so what do permissions and content look like on `/var/lib/lightdm-data/.cache/lightdm-gtk-greeter/state` as it seems that's where the session settings are stored.

From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen tearing with DRI3 enabled on Intel
Date: Fri, 07 Oct 2016 11:58:00 +0000
Message-ID: <19231.c252234573@nixpkgs.nixlore.dev>
In-Reply-To: <19231@nixpkgs.nixlore.dev>
References: <19231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19231#issuecomment-252234573
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have never been able get rid of the tearing with DRI3. An option, which is what I'm currently using, is to run compton with the vsync option.

From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: console.extraTTYs has no effect
Date: Tue, 19 May 2020 12:11:43 +0000
Message-ID: <88085.c630777675@nixpkgs.nixlore.dev>
In-Reply-To: <88085@nixpkgs.nixlore.dev>
References: <88085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88085#issuecomment-630777675
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, I have never used this option so I didn't notice it had no effect.
I'm not sure I understand what's supposed to do: I guess it was used to add more ttys before logind started to automatically spawn them on demand. If this is correct then yes, it should be removed.

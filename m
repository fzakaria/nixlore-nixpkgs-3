From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plank: Failed to get running applications
Date: Wed, 11 Jul 2018 16:13:20 +0000
Message-ID: <42873.c404226924@nixpkgs.nixlore.dev>
In-Reply-To: <42873@nixpkgs.nixlore.dev>
References: <42873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42873#issuecomment-404226924
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduced the issue on 18.09pre145524.2a8a5533d18 (Jellyfish).

It is fixed with the changes from @jtojnar and `services.bamf.enable = true;`.

Thank you very much!

(Would it be possible to enable it by default when plank is installed?)

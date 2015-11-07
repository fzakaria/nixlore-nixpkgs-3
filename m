From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: audio not working
Date: Sat, 07 Nov 2015 10:39:58 +0000
Message-ID: <10848.c154690620@nixpkgs.nixlore.dev>
In-Reply-To: <10848@nixpkgs.nixlore.dev>
References: <10848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10848#issuecomment-154690620
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have `hardware.pulseaudio.support32Bit` enabled? (I understand that you haven't changed the configuration at all, but it was the source of problem for me).

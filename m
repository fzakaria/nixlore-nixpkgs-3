From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus input methods having no effect in GTK2
Date: Fri, 18 Dec 2015 01:29:39 +0000
Message-ID: <11558.c165632394@nixpkgs.nixlore.dev>
In-Reply-To: <11558@nixpkgs.nixlore.dev>
References: <11558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11558#issuecomment-165632394
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linquize `ibus-anthy` and `ibus-mozc` are working fine as far as I can tell.

Side-note: I currently work on improving the current state of input method by adding new engines to ibus and fcitx and making the module integration better in #11254.
Ibus based engines are a little tricky, and my current experience is that fcitx works better most of the time.

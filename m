From: "bayazidbh" <bayazidbh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snap support
Date: Sat, 06 May 2023 11:19:36 +0000
Message-ID: <30336.c1537120009@nixpkgs.nixlore.dev>
In-Reply-To: <30336@nixpkgs.nixlore.dev>
References: <30336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30336#issuecomment-1537120009
X-GitHub-Login: bayazidbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iavael 

Well, my main desire is for a simple way to manage flatpak declaratively, having everything be done declaratively makes it very convenient for me.

But other than that, I was thinking of it more as a tentative support. I'd love to have Nix be able to use flatpak-build and have a way to automatically build flatpak apps instead of just installing them from flathub or other repo.

But for some apps, I'd probably not care and just want it to pull a binary from a repo -- just that the install process be declarative so I can put them inside my home-manager config.

Edit: Found someone who've made a module for [declarative-flatpak](https://github.com/GermanBread/declarative-flatpak), though not soon enough that I didn't spend a day trying to work out my own way of doing it (oh, well, I learned a lot at least).

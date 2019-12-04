From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zim: fix missing app name and icon on Wayland
Date: Wed, 04 Dec 2019 22:18:06 +0000
Message-ID: <73528.c561865042@nixpkgs.nixlore.dev>
In-Reply-To: <73528@nixpkgs.nixlore.dev>
References: <73528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73528#issuecomment-561865042
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it's awkward. Other package where this has been a problem generally use QT, which provides a function to set the app ID. It looks like the GTK equivalent might be [this](https://honk.sigxcpu.org/con/GTK__and_the_application_id.html).

Let me tinker with it.

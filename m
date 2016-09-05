From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to update xfce due to gst-plugins-good not building
Date: Mon, 05 Sep 2016 00:48:44 +0000
Message-ID: <18304.c244638525@nixpkgs.nixlore.dev>
In-Reply-To: <18304@nixpkgs.nixlore.dev>
References: <18304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18304#issuecomment-244638525
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have `nixpkgs.config.pulseaudio` enabled? This should then be fixed by c9bcec2e880897505dae6972bc32f8f3cfe2d3d7.

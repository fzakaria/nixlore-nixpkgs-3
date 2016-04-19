From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch default KDE to 5.5 Plasma.
Date: Tue, 19 Apr 2016 14:23:37 +0000
Message-ID: <14369.c211943416@nixpkgs.nixlore.dev>
In-Reply-To: <14369@nixpkgs.nixlore.dev>
References: <14369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14369#issuecomment-211943416
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Baughn do you need to turn of tearing prevention (vsync)? You can do that in KDE 5. System Settings > Display Monitor > Compositor. For some reason this setting disappear when you don't have any rendering backend for phonon (that happens if you set kde5.phonon.gstreamer.enable = false).

From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution repeatedly prompts for password
Date: Tue, 09 Feb 2021 17:33:25 +0000
Message-ID: <79075.c776110118@nixpkgs.nixlore.dev>
In-Reply-To: <79075@nixpkgs.nixlore.dev>
References: <79075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79075#issuecomment-776110118
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still important to me; I want to try Evolution on XFCE and I'm having difficulty figuring out which services I need to enable. I've got `programs.evolution.enable`, `services.gnome3.evolution-data-server.enable`, and `services.gnome3.gnome-keyring.enable` all set to true (and have restarted &c.) and I still get an error about a timeout in starting `org.freedesktop.secrets` whenever I try to authenticate Evolution with my email/calendar provider.

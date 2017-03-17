From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox crashes when opening file selection dialog
Date: Fri, 17 Mar 2017 22:35:59 +0000
Message-ID: <23785.c287488129@nixpkgs.nixlore.dev>
In-Reply-To: <23785@nixpkgs.nixlore.dev>
References: <23785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23785#issuecomment-287488129
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's because of https://github.com/NixOS/nixpkgs/issues/23474 -- Qt 5 uses GTK3's file dialogs now, so it needs `gsettings_desktop_schemas`. Let's close this as duplicate?

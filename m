From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasystray: add libappindicator-gtk3 for appindicator support
Date: Tue, 26 Jun 2018 20:47:11 +0000
Message-ID: <42184.c400456711@nixpkgs.nixlore.dev>
In-Reply-To: <42184@nixpkgs.nixlore.dev>
References: <42184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42184#issuecomment-400456711
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@msteen thank you for the info. Let's merge this now and think about shrinking `libappindicator-gtk3` separately. It might not be that bad after all since most desktops will use gtk3, python2 and cups anyway.

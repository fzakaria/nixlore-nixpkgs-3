From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] KDE PIM Applications
Date: Mon, 10 Jul 2017 20:05:15 +0000
Message-ID: <27224.c314219843@nixpkgs.nixlore.dev>
In-Reply-To: <27224@nixpkgs.nixlore.dev>
References: <27224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27224#issuecomment-314219843
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply installing 'breeze-icons' does not give kmail icons.

'qt5ct' on lumina tells me 'The QT_QPA_PLATFORMTHEME environment variable is not set correctly'.

But most importantly, without the rest of kde, the maildir does not work. Probably other mail plugins also do not work.

One of the errors is "Error loading KCM plugin "kcm_kmail" "The shared library was not found."

The 'invalid parent' only happens the first time when logging into a fresh plasma and starting kmail for the first time.

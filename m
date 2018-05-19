From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding a deprecated notice to libgnome-keyring-X to the "Long description"
Date: Sat, 19 May 2018 14:46:36 +0000
Message-ID: <40764.c390409843@nixpkgs.nixlore.dev>
In-Reply-To: <40764@nixpkgs.nixlore.dev>
References: <40764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40764#issuecomment-390409843
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GitHub repository is just a read-only mirror. You will need to open an issue on [GNOME Bugzilla](https://bugzilla.gnome.org/enter_bug.cgi?product=gnome-keyring), if you want the README changed. You can add [your patch](https://github.com/GNOME/libgnome-keyring/pull/1.patch) as an attachment.

Evolution in nixpkgs have used libsecret for a long time now. The thing you might need is GNOME Keyring which is a backend used by `libgnome-keyring` and `libsecret`. You may use other backend like KWallet, your desktop environment should already contain some keyring manager.

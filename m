From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liferea: settings not saved
Date: Sat, 28 Apr 2018 14:59:42 +0000
Message-ID: <39650.c385182155@nixpkgs.nixlore.dev>
In-Reply-To: <39650@nixpkgs.nixlore.dev>
References: <39650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39650#issuecomment-385182155
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need dconf installed for all GTK applications. There is already an issue about that https://github.com/NixOS/nixpkgs/issues/11239

The GNOME Keyring part looks like an upstream bug.

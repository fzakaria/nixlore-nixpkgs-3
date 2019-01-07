From: "andyholmes" <andyholmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Mon, 07 Jan 2019 18:17:34 +0000
Message-ID: <47059.c452029834@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-452029834
X-GitHub-Login: andyholmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like the mousepad plugin will try to load which fails on wayland:

Mousepad should be preempted on Wayland as long as the `XDG_SESSION_TYPE` env variable is set properly.

> The service will log all communications to the journal.

Debugging is only on during the period [*Generate Support Log*](https://github.com/andyholmes/gnome-shell-extension-gsconnect/wiki/Help#generate-support-log) is active or if turned manually in the hidden development panel.

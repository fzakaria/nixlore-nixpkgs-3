From: "andyholmes" <andyholmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Wed, 26 Sep 2018 21:10:38 +0000
Message-ID: <47059.c424870891@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-424870891
X-GitHub-Login: andyholmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any errors in journalctl for gnome-shell? That seems like the extension is being loaded multiple times or something is failing during the `disable()` hook.

From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure dbus detects new services
Date: Mon, 12 Dec 2016 16:02:30 +0000
Message-ID: <20871.c266469614@nixpkgs.nixlore.dev>
In-Reply-To: <20871@nixpkgs.nixlore.dev>
References: <20871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20871#issuecomment-266469614
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will need more time than I currently have to debug this. Maybe tomorrow morning.
The strange thing is that it worked for me.
Could it be that dbus is started even before /run/current-system is created ?

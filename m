From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: enable dbus features, fix playback issues
Date: Sat, 18 Jan 2020 20:01:36 +0000
Message-ID: <77853.c575933592@nixpkgs.nixlore.dev>
In-Reply-To: <77853@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853#issuecomment-575933592
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried using the web app. I can use it to control spotifyd but only because it has my credentials cached since earlier. If I start up a fresh spotifyd instance then I cannot control it using the web app (unless I connect to it in some other way first). I guess this is because the web app cannot scan the local network for Spotify Connect clients.

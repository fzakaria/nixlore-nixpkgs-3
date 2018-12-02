From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager: rename systemd service back to match upstream
Date: Sun, 02 Dec 2018 15:53:38 +0000
Message-ID: <51383.c443517873@nixpkgs.nixlore.dev>
In-Reply-To: <51383@nixpkgs.nixlore.dev>
References: <51383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51383#issuecomment-443517873
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there was a misunderstanding. What I meant to say is that we patch the NetworkManager-wait-online.service for 18.09 to point to `network-manager.service` and undo the renaming for master so that this renaming is not necessary.
The code for 18.09 is on the `release-18.09` branch.
My pull request will fix master so that only the 18.09 stuff needs to be done.

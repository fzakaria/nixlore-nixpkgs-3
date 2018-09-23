From: "andyholmes" <andyholmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sun, 23 Sep 2018 15:43:13 +0000
Message-ID: <47059.c423825582@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-423825582
X-GitHub-Login: andyholmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, Caribou will probably be removed eventually, since it's deprecated by Gnome. As far as the native messaging host it should exit when the browser exits, since that's the parent process.

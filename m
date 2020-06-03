From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could an interrupted nixos-rebuild fail to release locks, preventing future rebuilds?
Date: Wed, 03 Jun 2020 03:43:46 +0000
Message-ID: <63183.c637934502@nixpkgs.nixlore.dev>
In-Reply-To: <63183@nixpkgs.nixlore.dev>
References: <63183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63183#issuecomment-637934502
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know whether it was safe, but `systemctl restart`ing the daemon seemed to work. I don't recall having had this problem again.

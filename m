From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Tue, 17 Dec 2019 10:06:08 +0000
Message-ID: <53843.c566472645@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-566472645
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh Autologin requries a defaultSession to be selected. So I believe it choose `head cfg.displayManager.sessionData.sessionNames` when you didn't set one. I believe the option description describe this well. As for https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-566452499, we hope to eliminate this in 20.03 (default to false) https://github.com/NixOS/nixpkgs/pull/68371.

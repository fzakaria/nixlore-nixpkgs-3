From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating nix-channel with sudo fails
Date: Mon, 18 Apr 2016 10:22:55 +0000
Message-ID: <14796.c211315778@nixpkgs.nixlore.dev>
In-Reply-To: <14796@nixpkgs.nixlore.dev>
References: <14796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14796#issuecomment-211315778
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be due to the fact that `sudo` clears the environment, does that work better with `sudo -E`?

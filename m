From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Startx displayManager doesn't pass xserverArgs to X
Date: Sun, 03 May 2020 07:25:12 +0000
Message-ID: <80198.c623068158@nixpkgs.nixlore.dev>
In-Reply-To: <80198@nixpkgs.nixlore.dev>
References: <80198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80198#issuecomment-623068158
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that you mention it though, modifying the startx script slightly is much cleaner than what I did.  
Not the server args though, just the sysserverrc variable.

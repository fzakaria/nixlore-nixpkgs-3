From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell doesn't see new applications without restarting
Date: Tue, 12 May 2020 13:46:35 +0000
Message-ID: <87668.c627356316@nixpkgs.nixlore.dev>
In-Reply-To: <87668@nixpkgs.nixlore.dev>
References: <87668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87668#issuecomment-627356316
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I agree that patching gnome-shell seems like probably the best fix here, though I wonder if we couldn't hack something up by making our own shadow symlink tree and ensuring stuff gets touched?)

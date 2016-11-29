From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Application launcher menu is not updated
Date: Tue, 29 Nov 2016 13:27:23 +0000
Message-ID: <20776.c263569551@nixpkgs.nixlore.dev>
In-Reply-To: <20776@nixpkgs.nixlore.dev>
References: <20776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20776#issuecomment-263569551
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce half of this issue, specifically, restarting does not update the menu. However, running `kbuildsycoca5` manually *does* update the menu for me. `startkde` is supposed to run `kbuildsycoca5` during startup, so I think something is wrong there.

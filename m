From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim: usable defaults
Date: Tue, 27 Oct 2015 19:49:22 +0000
Message-ID: <10233.c151622841@nixpkgs.nixlore.dev>
In-Reply-To: <10233@nixpkgs.nixlore.dev>
References: <10233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10233#issuecomment-151622841
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aneeshusa How did you configure nvim with plugins? I used the nixos infrastructure for vim plugins, which should also work for nvim, but doesn't for me. I guess that's another topic, though.

On topic: An option like `vim.enable` would also set `$EDITOR` to `vim` right? I am not sure what my opinion is on this, though I think: We shouldn't ship defaults but if someone wants to maintain a set of defaults and provide options to auto-set them (not setting them as default but having an option to enable them), I personally wouldn't mind. I still think that the time spend for approaching this could be put into other things which are considerably more relevant.

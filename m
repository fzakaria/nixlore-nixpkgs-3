From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: provide a default vimrc
Date: Fri, 26 Feb 2016 22:48:20 +0000
Message-ID: <13486.c189515046@nixpkgs.nixlore.dev>
In-Reply-To: <13486@nixpkgs.nixlore.dev>
References: <13486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13486#issuecomment-189515046
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MarcWeber which of these scenarios do you think is more likely?

### Scenario A
1. I'm a new user! What is this NixOS thing everyone keeps talking about?
2. Download NixOS
3. Hmm, this installer is kind of rough, and it produced a config file that doesn't look quite right.
4. Let me `vim` quickly to fix it. How do I do that?
5. Ah! `nix-env -i vim`
6. `vim`
7. WTF, why do my arrow keys produce letter codes and the backspace key doesn't do what I expect?
8. This NixOS thing seems stupid. They can't even get `vim` right!

### Scenario B
1. I'm a new user! What is this NixOS thing everyone keeps talking about?
2. Download NixOS
3. Hmm, this installer is kind of rough, and it produced a config file that doesn't look quite right.
4. Let me `vim` quickly to fix it. How do I do that?
5. Ah! `nix-env -i vim`
6. `vim`
7. WTF, WHO ARE THESE PEOPLE WHO CALL IT VIM WITH `nocompatible` ON BY DEFAULT??? THIS IS NO VIM!!! THIS SHOULD BE CALLED `vim-with-nocompatible-on-by-default-for-weirdos`
8. I'm going to go tell the `vim` user groups that they should never use NixOS because if they butcher pure `vim`, they can't be trusted with anything.

@jagajaga thanks, and sorry for getting heated before :smile:

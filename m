From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim: usable defaults
Date: Mon, 12 Oct 2015 13:54:19 +0000
Message-ID: <10233.c147406064@nixpkgs.nixlore.dev>
In-Reply-To: <10233@nixpkgs.nixlore.dev>
References: <10233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10233#issuecomment-147406064
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Upstream vim does provide defaults: The default is that the user has to configure vim to fit his needs and that's exactly the reason why I **strongly vote against a default-vimrc**.

Vim is a tool that users have to configure to their very specific needs. There are people out there (for example me) that do not even share their vim configuration because they consider it as something really private and intimate.

I'd go the archlinux-kindof way here: `default vimrc == empty vimrc`!

---

Edit: Though using the example vimrc from the vim project itself is okay for me.

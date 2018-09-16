From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we get rid of qt4?
Date: Sun, 16 Sep 2018 02:48:51 +0000
Message-ID: <46719.c421677677@nixpkgs.nixlore.dev>
In-Reply-To: <46719@nixpkgs.nixlore.dev>
References: <46719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46719#issuecomment-421677677
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I'd be okay with removing macOS from its supported platforms too, although the main difference to me is that removing the package entirely forces us to go through its dependents and making sure that they don't actually need it, whereas changing platforms might just silently make packages disappear for macOS 😄

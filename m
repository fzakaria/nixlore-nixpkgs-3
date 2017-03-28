From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: running kde5 applications without kde as desktop manager
Date: Tue, 28 Mar 2017 23:19:11 +0000
Message-ID: <13715.c289934336@nixpkgs.nixlore.dev>
In-Reply-To: <13715@nixpkgs.nixlore.dev>
References: <13715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13715#issuecomment-289934336
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cleverca22 You removed the GTK references from Qt 5.6 in dd3e27f2e72ec3da756df0382b2031eae9f900ce which seemed to fix this problem. Can you still reproduce this with NixOS 17.03?

@mikefaille Could you please double-check which Qt version your Dolphin is built with? You can check under `Help > About Dolphin > Libraries`.

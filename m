From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GDM wayland improvements
Date: Wed, 02 May 2018 16:35:35 +0000
Message-ID: <39615.c386040678@nixpkgs.nixlore.dev>
In-Reply-To: <39615@nixpkgs.nixlore.dev>
References: <39615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39615#issuecomment-386040678
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the culprit was `plymouth`, disabling made things work as expected. I'm guessing that plymouth has control of the display when GDM first tries to launch or something.

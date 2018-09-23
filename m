From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sun, 23 Sep 2018 06:08:06 +0000
Message-ID: <47059.c423794293@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-423794293
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice fixes, now I have it running on a second box and manage to discover and connect my Phone. I can send commands to my phone like `find my phone` stuff from the UI. Running commands from the phone on the gnome desktop seems to work as well. I can also send files from my desktop to my phone.

I tested sending a file from my phone with kdeconnect, that worked and a notification showed up in gnome giving me the option to open the directory or open the file.

The mounting of files seems to work, though not integrated to so I could find how to make it do that through nautilus. But I could do that from the context menu in the gsettings application which open nautilus and let me browse the phone.

Messaging seems to pop up as well. It seems to work to send SMS through it as well.

So feature-wise, I think we're getting there.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notify-osd cannot send message
Date: Sat, 16 Feb 2019 07:26:58 +0000
Message-ID: <55817.c464304725@nixpkgs.nixlore.dev>
In-Reply-To: <55817@nixpkgs.nixlore.dev>
References: <55817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55817#issuecomment-464304725
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup. And I would guess that Plasma already has its own notification server that occupies the `org.freedesktop.Notifications` interface. You will need to find a way to disable Plasma’s notification server if you want to use `notify-osd` in its stead.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate GNOME wayland support
Date: Sun, 04 Feb 2018 21:16:19 +0000
Message-ID: <32806.c362940325@nixpkgs.nixlore.dev>
In-Reply-To: <32806@nixpkgs.nixlore.dev>
References: <32806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32806#issuecomment-362940325
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samdroid-apps

1. That is conguent with my findings and it begs two questions:
    1. Why does GDM run in X even when we are setting `Wayland=true`? 
    2. Can GDM running on X launch wayland sessions?
2. That is probably emitted by `gnome-session-failed` program from `gnome-session`. Though the message itself might come from a different source (GTK?)

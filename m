From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11: split gnome3 and gnome2 deps
Date: Fri, 06 Dec 2019 01:22:27 +0000
Message-ID: <73407.c562390972@nixpkgs.nixlore.dev>
In-Reply-To: <73407@nixpkgs.nixlore.dev>
References: <73407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73407#issuecomment-562390972
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know if the JavaFX/Swing/whatever is toolkit independent? Is the API abstract enough that apps do not have to care about which version of GTK are we using? If so removing gnome2 deps altogether would be a good idea.

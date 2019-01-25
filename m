From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-settings-daemon: bypass polkit by using an suid wrapper
Date: Fri, 25 Jan 2019 21:04:00 +0000
Message-ID: <54584.c457727518@nixpkgs.nixlore.dev>
In-Reply-To: <54584@nixpkgs.nixlore.dev>
References: <54584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54584#issuecomment-457727518
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think removing it is necessary – single unused field in some hashmap will not cause any problem.

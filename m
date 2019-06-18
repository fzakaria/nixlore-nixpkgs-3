From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutter: 0.94.2 -> 0.94.3
Date: Tue, 18 Jun 2019 20:52:09 +0000
Message-ID: <63429.c503307055@nixpkgs.nixlore.dev>
In-Reply-To: <63429@nixpkgs.nixlore.dev>
References: <63429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63429#issuecomment-503307055
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested shutter on master (with and without this PR) and release-19.03 on NixOS with GNOME3 desktop. 

Instead of capturing the screen, it captures a picture consisting of multiple copies of it's own application icon, side by side. I guess merging this doesn't make it worse, but shutter seems broken now. (It works fine in release-18.09 (EDIT: .03 -> .09).)

Does this have something to do with wayland? Is GNOME3 using wayland since 19.03?

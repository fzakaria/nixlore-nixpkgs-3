From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Graphical installer for NixOS
Date: Mon, 02 Apr 2018 14:15:26 +0000
Message-ID: <21662.c377938406@nixpkgs.nixlore.dev>
In-Reply-To: <21662@nixpkgs.nixlore.dev>
References: <21662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21662#issuecomment-377938406
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The developers of [elementary OS](https://elementary.io/) and [Pop!_OS](https://system76.com/pop) (System76) are creating a new Installer. They say all available installers are complicated to modify and don't have good user experience.

https://medium.com/elementaryos/meet-the-upcoming-installer-a499341218f5
https://github.com/elementary/installer/wiki

The Frontend is written in Vala and Gtk+ while the backend is written in Rust.

https://github.com/elementary/installer
https://github.com/pop-os/distinst

They want to have it ready in April 2018 for their distros.

By using it we could have very user friendly design like elementary OS and build on a clean and modern foundation. What do you think?

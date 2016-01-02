From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot add printer with GNOME GUI (grayed out)
Date: Sat, 02 Jan 2016 16:15:00 +0000
Message-ID: <12058.c168403247@nixpkgs.nixlore.dev>
In-Reply-To: <12058@nixpkgs.nixlore.dev>
References: <12058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12058#issuecomment-168403247
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Read the org.fedoraproject.Config.Printing dbus service file, it's probably trying to execute the daemon due to auto activation but cannot find it.

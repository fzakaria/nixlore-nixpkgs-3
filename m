From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual recommends insecure configuration
Date: Tue, 18 Jul 2017 21:25:15 +0000
Message-ID: <25987.c316202629@nixpkgs.nixlore.dev>
In-Reply-To: <25987@nixpkgs.nixlore.dev>
References: <25987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25987#issuecomment-316202629
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the `uaccess` tag, udev sets acls for the user on the currently active seat: https://github.com/systemd/systemd/blob/master/src/udev/udev-builtin-uaccess.c

It makes sense and should be safe to use is as a default.

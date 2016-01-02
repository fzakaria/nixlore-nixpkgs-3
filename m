From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot add printer with GNOME GUI (grayed out)
Date: Sat, 02 Jan 2016 21:06:45 +0000
Message-ID: <12058.c168428187@nixpkgs.nixlore.dev>
In-Reply-To: <12058@nixpkgs.nixlore.dev>
References: <12058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12058#issuecomment-168428187
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed system-config-printer dbus service file in commit 1979034956c44d4d71d38a9dedf10de27a6f2095 (and made upstream issue: https://github.com/twaugh/system-config-printer/issues/28).

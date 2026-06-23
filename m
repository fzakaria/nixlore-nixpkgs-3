From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: network-manager module pulls in nm-applet
Date: Tue, 23 Jun 2026 17:35:44 +0000
Message-ID: <24860.c4781846210@nixpkgs.nixlore.dev>
In-Reply-To: <24860@nixpkgs.nixlore.dev>
References: <24860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24860#issuecomment-4781846210
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed, network-manager module no longer pulls nm-applet and plugins array empty by default

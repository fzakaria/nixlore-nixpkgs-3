From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS tests waitForUnit does not handle oneshots
Date: Thu, 21 Dec 2023 16:09:27 +0000
Message-ID: <62155.c1866577028@nixpkgs.nixlore.dev>
In-Reply-To: <62155@nixpkgs.nixlore.dev>
References: <62155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62155#issuecomment-1866577028
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very very relevant. Do we have any other way of fixing this ?

Listening to DBUS is one way to fix it. Maybe looking at journalctl ?

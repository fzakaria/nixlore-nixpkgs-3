From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update network-manager to 1.0.2
Date: Thu, 21 May 2015 08:56:06 +0000
Message-ID: <7913.c104186030@nixpkgs.nixlore.dev>
In-Reply-To: <7913@nixpkgs.nixlore.dev>
References: <7913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7913#issuecomment-104186030
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upstream bug, they are not including `gio/gio.h`. You have to patch the sources. Closing.

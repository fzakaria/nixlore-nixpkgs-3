From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: [WIP] new version and socket activation
Date: Thu, 08 Sep 2016 13:20:41 +0000
Message-ID: <18382.c245594713@nixpkgs.nixlore.dev>
In-Reply-To: <18382@nixpkgs.nixlore.dev>
References: <18382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18382#issuecomment-245594713
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar - that's unrelated.

This PR relates to socket activation of the **user** dbus instance, whereas #16514 has to do with restarting the **system** dbus instance.

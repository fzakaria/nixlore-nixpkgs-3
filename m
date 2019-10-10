From: "alexbakker" <alexbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: add new emulator dependencies
Date: Thu, 10 Oct 2019 19:28:54 +0000
Message-ID: <70857.c540744094@nixpkgs.nixlore.dev>
In-Reply-To: <70857@nixpkgs.nixlore.dev>
References: <70857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70857#issuecomment-540744094
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added dbus, libxcb and libudev to the list of dependencies and confirmed that the emulator toolbar can be used without crashing Android Studio.

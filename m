From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quaternion: 0.0.9.2 -> 0.0.9.3
Date: Sun, 04 Nov 2018 10:52:57 +0000
Message-ID: <49318.c435659545@nixpkgs.nixlore.dev>
In-Reply-To: <49318@nixpkgs.nixlore.dev>
References: <49318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49318#issuecomment-435659545
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My segfaults are entirely about making GLX go, are likely caused by X forwarding, and they disappear if I run with `QT_XCB_GL_INTEGRATION=none`.

> I kept getting segfaults.

What kind of segfaults were you seeing: on startup or during longer term use of the application? I haven't used it heavily, but it is able to send and receive messages.

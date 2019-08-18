From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd user services are not stopped automatically
Date: Sun, 18 Aug 2019 15:44:00 +0000
Message-ID: <65462.c522332404@nixpkgs.nixlore.dev>
In-Reply-To: <65462@nixpkgs.nixlore.dev>
References: <65462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65462#issuecomment-522332404
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My capabilites in perl and my deep knowledge in systemd and dbus make it more difficult to provide a fix.

In https://github.com/NixOS/nixpkgs/pull/44990 the logic for reloading user units was introduced. Maybe anyone of the reviewers or the author have some interesting input.

CC @Ma27 @Mic92 @edolstra

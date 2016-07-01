From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add system-wise kbd search path
Date: Fri, 01 Jul 2016 12:18:51 +0000
Message-ID: <16642.c229932518@nixpkgs.nixlore.dev>
In-Reply-To: <16642@nixpkgs.nixlore.dev>
References: <16642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16642#issuecomment-229932518
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't this mean that any change to the system path triggers (or should trigger) a reload of `systemd-vconsole-setup`? That seems undesirable.

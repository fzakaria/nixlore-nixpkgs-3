From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: hardwire path to libGL.so.1
Date: Sat, 22 Sep 2018 17:50:23 +0000
Message-ID: <47175.c423761522@nixpkgs.nixlore.dev>
In-Reply-To: <47175@nixpkgs.nixlore.dev>
References: <47175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47175#issuecomment-423761522
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks, like it need to be fixed once more, and apply libGL hardwiring on non-darwin only.

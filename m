From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: integrate a new CoreFoundation
Date: Tue, 09 Oct 2018 18:37:55 +0000
Message-ID: <46704.c428303265@nixpkgs.nixlore.dev>
In-Reply-To: <46704@nixpkgs.nixlore.dev>
References: <46704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46704#issuecomment-428303265
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably fine for now, maybe with a note that the major blocker is those locks so if someone cares enough and can put in a bit of work, we could probably keep it working.

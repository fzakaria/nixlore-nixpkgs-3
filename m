From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS Tests: record an flv of the test
Date: Wed, 03 Jan 2018 18:10:00 +0000
Message-ID: <33299.c355083631@nixpkgs.nixlore.dev>
In-Reply-To: <33299@nixpkgs.nixlore.dev>
References: <33299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33299#issuecomment-355083631
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it isn't enabled by default (it isn't AFAIK), the only overhead is this couple of additional packages into (test-time) closure.  I'd think we can take this approach and leave improvements (QXL?) to later.

I'm actually not sure about recording the keymap tests by default.  I assumed Aszlig already had understood the problem there well enough.

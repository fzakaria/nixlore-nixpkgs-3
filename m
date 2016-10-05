From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] lxqt: init at 0.11
Date: Wed, 05 Oct 2016 00:36:40 +0000
Message-ID: <19212.c251552854@nixpkgs.nixlore.dev>
In-Reply-To: <19212@nixpkgs.nixlore.dev>
References: <19212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19212#issuecomment-251552854
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! I had once an attempt to bring LXQt to NixOS but was somewhat disappointed in the end (I think multi-monitor support was somehow broken at that time) and abandoned it.

Two small issues from 5 minute testing in a VM:
- No start menu icon (is this perhaps intended?);
- `lxqt-config-monitor` doesn't work.

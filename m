From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synaptics: fix tapButtons setting
Date: Tue, 04 Nov 2014 08:46:17 +0000
Message-ID: <4823.c61609137@nixpkgs.nixlore.dev>
In-Reply-To: <4823@nixpkgs.nixlore.dev>
References: <4823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4823#issuecomment-61609137
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, I did an upgrade and tapping worked fine. Maybe it only affects it when disabling?
I wonder why TapButton use fingersMap, and ClickFinger use buttonsMap. That's confusing.

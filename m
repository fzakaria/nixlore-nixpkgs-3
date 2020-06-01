From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigbee2mqtt package & module
Date: Mon, 01 Jun 2020 16:57:15 +0000
Message-ID: <72320.c636985139@nixpkgs.nixlore.dev>
In-Reply-To: <72320@nixpkgs.nixlore.dev>
References: <72320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72320#issuecomment-636985139
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus 
I'll look into writing a simple test
The problem is, i'm pretty sure zigbee2mqtt will not start if the zigbee usb device is not available.
Edit:
It just occurred to me, that maybe, the test should just check that we get the _right_ error message.

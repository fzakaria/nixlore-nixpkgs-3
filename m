From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pivx wallet pivx: 3.2.0 -> 3.4.0
Date: Thu, 26 Sep 2019 15:56:40 +0000
Message-ID: <67412.c535570279@nixpkgs.nixlore.dev>
In-Reply-To: <67412@nixpkgs.nixlore.dev>
References: <67412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67412#issuecomment-535570279
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut 
I'm done I guesss. I added a test, added `wrapQtAppsHook` to solve the `qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""` issue. Should build both `pivx` and `pivxd` just fine.

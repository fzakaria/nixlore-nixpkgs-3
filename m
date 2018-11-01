From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: use SIGINT instead of SIGTERM to shut down
Date: Thu, 01 Nov 2018 15:17:33 +0000
Message-ID: <49571.c435074364@nixpkgs.nixlore.dev>
In-Reply-To: <49571@nixpkgs.nixlore.dev>
References: <49571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49571#issuecomment-435074364
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I can't seem to reproduce it in the test. Can you?

100%. Without this, I'm waiting for timeout every time.

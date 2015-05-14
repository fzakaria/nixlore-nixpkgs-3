From: "ericbmerritt" <ericbmerritt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Ocaml enhancements
Date: Thu, 14 May 2015 13:10:30 +0000
Message-ID: <7823.c102030402@nixpkgs.nixlore.dev>
In-Reply-To: <7823@nixpkgs.nixlore.dev>
References: <7823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7823#issuecomment-102030402
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl this is updated in response to your comments. Be aware though that several of these packages require 4.02.1 so you will have to over ride and set ocaml to 4.02.1 to test these. I also added re2, textutils, and core_extended. I usually don't like adding to a pr once its in flight, but given the nature of this one it made sense.

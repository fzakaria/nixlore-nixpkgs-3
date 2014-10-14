From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libpcap fails build on Darwin
Date: Tue, 14 Oct 2014 11:17:34 +0000
Message-ID: <4515.c59027075@nixpkgs.nixlore.dev>
In-Reply-To: <4515@nixpkgs.nixlore.dev>
References: <4515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4515#issuecomment-59027075
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is that the linux pcap type is forced instead of auto-detected.

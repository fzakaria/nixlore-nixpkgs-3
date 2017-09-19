From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tshark: init at version 2.4.0
Date: Tue, 19 Sep 2017 07:04:28 +0000
Message-ID: <29557.c330449124@nixpkgs.nixlore.dev>
In-Reply-To: <29557@nixpkgs.nixlore.dev>
References: <29557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29557#issuecomment-330449124
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm. So you want to say that when you build wireshark-cli on master branch, GUI gets compiled even though neither Qt nor GTK is actually in buildInputs?
Right. my mistake, I must have been confused by a leftover package :s I just kept the aliasing diff.

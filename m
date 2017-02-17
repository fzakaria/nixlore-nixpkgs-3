From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: add programs.wireshark option
Date: Fri, 17 Feb 2017 12:38:09 +0000
Message-ID: <22882.c280638447@nixpkgs.nixlore.dev>
In-Reply-To: <22882@nixpkgs.nixlore.dev>
References: <22882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22882#issuecomment-280638447
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin: What are the effects of that change? Less damage if dumpcap gets compromised, at the expense of allowing everyone on the system to monitor the packets? Would it be possible to use capabilities _and_ give access only to the 'wireshark' group? (I really like the 'wireshark' group feature.)

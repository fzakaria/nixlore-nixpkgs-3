From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tshark: init at version 2.4.0
Date: Tue, 19 Sep 2017 06:51:08 +0000
Message-ID: <29557.c330446411@nixpkgs.nixlore.dev>
In-Reply-To: <29557@nixpkgs.nixlore.dev>
References: <29557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29557#issuecomment-330446411
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. So you want to say that when you build `wireshark-cli` on `master` branch, GUI gets compiled even though neither Qt nor GTK is actually in `buildInputs`?

From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 8.0.6 -> 8.1.1
Date: Wed, 30 Oct 2019 10:59:14 +0000
Message-ID: <71365.c547846058@nixpkgs.nixlore.dev>
In-Reply-To: <71365@nixpkgs.nixlore.dev>
References: <71365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71365#issuecomment-547846058
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of our laptop users on master experienced similar issues. It would be nice to have a NixOS test for this issue but it doesn't seem to be reproducible, at least in the field.

Shall we revert for now?

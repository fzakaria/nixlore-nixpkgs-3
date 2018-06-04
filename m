From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker has go in its closure, causing a huge closure size increase
Date: Mon, 04 Jun 2018 03:29:32 +0000
Message-ID: <41152.c394225107@nixpkgs.nixlore.dev>
In-Reply-To: <41152@nixpkgs.nixlore.dev>
References: <41152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41152#issuecomment-394225107
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep. Go closure literally doubled due to 1a9316e47d378d3a56e0d21fecaff017bb50e3c0.

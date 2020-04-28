From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq-zorns-lemma: 8.9.0 -> 8.11.0
Date: Tue, 28 Apr 2020 09:28:40 +0000
Message-ID: <86090.c620490418@nixpkgs.nixlore.dev>
In-Reply-To: <86090@nixpkgs.nixlore.dev>
References: <86090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86090#issuecomment-620490418
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Gtk is broken: its pkg-config file reads: “Version: 3.24.17” when it should read “3.24.18”.

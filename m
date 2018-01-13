From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Firefox: do not crash on print dialog.
Date: Sat, 13 Jan 2018 10:51:46 +0000
Message-ID: <30242.c357425726@nixpkgs.nixlore.dev>
In-Reply-To: <30242@nixpkgs.nixlore.dev>
References: <30242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30242#issuecomment-357425726
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `desktop_schemas` required for GTK dialogues are now correctly propagated, the missing space is still an issue, though.

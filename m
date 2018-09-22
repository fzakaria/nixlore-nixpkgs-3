From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyslogd: fix broken module
Date: Sat, 22 Sep 2018 15:16:40 +0000
Message-ID: <47134.c423751076@nixpkgs.nixlore.dev>
In-Reply-To: <47134@nixpkgs.nixlore.dev>
References: <47134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47134#issuecomment-423751076
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Maybe you're right. I was imagining that you might want to log other things via rsyslogd instead of just duplicating journald, but perhaps that doesn't really make sense in the presence of journald at all.

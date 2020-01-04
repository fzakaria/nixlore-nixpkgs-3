From: "thoferon" <thoferon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IndexDB still broken on Firefox 71
Date: Sat, 04 Jan 2020 08:08:09 +0000
Message-ID: <76899.c570766197@nixpkgs.nixlore.dev>
In-Reply-To: <76899@nixpkgs.nixlore.dev>
References: <76899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76899#issuecomment-570766197
X-GitHub-Login: thoferon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people in need of a workaround in the meantime, `nixpkgs.firefox-beta-bin` (72.0b4) fixed the issue for me.

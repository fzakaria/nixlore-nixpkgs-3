From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Submit/cups update
Date: Sat, 26 Oct 2013 12:02:45 +0000
Message-ID: <1120.c27144923@nixpkgs.nixlore.dev>
In-Reply-To: <1120@nixpkgs.nixlore.dev>
References: <1120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1120#issuecomment-27144923
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting LogLevel to debug or debug2 and commenting syslog lines might be useful. You'll get logs at /var/log/cups/*

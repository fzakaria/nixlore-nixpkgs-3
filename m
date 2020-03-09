From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: install missing gsettings schemas
Date: Mon, 09 Mar 2020 17:59:18 +0000
Message-ID: <82156.c596686131@nixpkgs.nixlore.dev>
In-Reply-To: <82156@nixpkgs.nixlore.dev>
References: <82156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82156#issuecomment-596686131
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are few places in the launcher that open the gtk file picker. Without this the program crashes right away.

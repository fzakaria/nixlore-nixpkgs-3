From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] upower: 0.99.10 -> 0.99.11
Date: Sun, 08 Sep 2019 10:41:21 +0000
Message-ID: <68037.c529190558@nixpkgs.nixlore.dev>
In-Reply-To: <68037@nixpkgs.nixlore.dev>
References: <68037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68037#issuecomment-529190558
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that we hard depend on libgudev, which is glib wrapper around udev, which is part of systemd, `useSystemd = false` does not make sense anymore.
